import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/widgets/responsive_container.dart';
import '../../auth_profile/data/auth_repository.dart';
import '../../auth_profile/data/registration_repository.dart';
import '../../auth_profile/domain/program_registration.dart';
import '../../documents/screens/room_documents_tab.dart';
import '../../practice_stats/screens/room_practice_tab.dart';
import '../../sessions/screens/room_sessions_tab.dart';
import '../data/room_matching_repository.dart';
import '../domain/compatibility_match.dart';
import '../domain/room_member.dart';
import '../domain/study_room.dart';

class StudyRoomDetailScreen extends ConsumerStatefulWidget {
  final String roomId;

  const StudyRoomDetailScreen({super.key, required this.roomId});

  @override
  ConsumerState<StudyRoomDetailScreen> createState() =>
      _StudyRoomDetailScreenState();
}

class _StudyRoomDetailScreenState extends ConsumerState<StudyRoomDetailScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final roomAsync = ref.watch(studyRoomProvider(widget.roomId));
    final profileAsync = ref.watch(currentProfileProvider);
    final profile = profileAsync.value;
    final userId = profile?.id;
    return roomAsync.when(
      loading: () => Scaffold(
        appBar: AppBar(title: const Text('Phòng học')),
        body: const Center(child: CircularProgressIndicator()),
      ),
      error: (error, _) => Scaffold(
        appBar: AppBar(title: const Text('Phòng học')),
        body: _RoomLoadError(
          message: 'Không thể tải phòng học: $error',
          onRetry: () => ref.invalidate(studyRoomProvider(widget.roomId)),
        ),
      ),
      data: (room) => _buildRoomTabs(room, userId),
    );
  }

  Widget _buildRoomTabs(StudyRoom room, String? userId) {
    final isMentor = room.mentorId == userId;
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FB),
      appBar: AppBar(
        title: Text(room.name),
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          tabAlignment: TabAlignment.center,
          indicatorSize: TabBarIndicatorSize.tab,
          indicator: BoxDecoration(
            color: const Color(0xFFEDEBFF),
            borderRadius: BorderRadius.circular(12),
          ),
          indicatorPadding: const EdgeInsets.symmetric(
            vertical: 6,
            horizontal: 3,
          ),
          labelColor: const Color(0xFF4338A8),
          unselectedLabelColor: const Color(0xFF64748B),
          labelStyle: const TextStyle(fontWeight: FontWeight.w700),
          dividerColor: const Color(0xFFE7EAF2),
          tabs: const [
            Tab(text: 'Tổng quan / Thành viên'),
            Tab(text: 'Tài liệu'),
            Tab(text: 'Ôn tập'),
            Tab(text: 'Buổi học'),
          ],
        ),
      ),
      body: ResponsiveContainer(
        maxWidth: 960,
        padding: EdgeInsets.zero,
        child: TabBarView(
          controller: _tabController,
          children: [
            _KeepAliveTab(
              key: ValueKey('overview-${room.id}'),
              child: _RoomOverview(room: room, currentUserId: userId),
            ),
            _KeepAliveTab(
              key: ValueKey('documents-${room.id}'),
              child: RoomDocumentsTab(
                roomId: room.id,
                currentUserId: userId,
                isMentor: isMentor,
              ),
            ),
            _KeepAliveTab(
              key: ValueKey('practice-${room.id}'),
              child: RoomPracticeTab(
                roomId: room.id,
                currentUserId: userId,
                isMentor: isMentor,
              ),
            ),
            _KeepAliveTab(
              key: ValueKey('sessions-${room.id}'),
              child: RoomSessionsTab(
                roomId: room.id,
                currentUserId: userId,
                isMentor: isMentor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _KeepAliveTab extends StatefulWidget {
  final Widget child;

  const _KeepAliveTab({super.key, required this.child});

  @override
  State<_KeepAliveTab> createState() => _KeepAliveTabState();
}

class _KeepAliveTabState extends State<_KeepAliveTab>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return widget.child;
  }
}

class _RoomStatusBadge extends StatelessWidget {
  final bool isOpen;

  const _RoomStatusBadge({required this.isOpen});

  @override
  Widget build(BuildContext context) {
    final color = isOpen
        ? const Color(0xFF0F8A72)
        : Theme.of(context).colorScheme.onSurfaceVariant;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.18)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isOpen ? Icons.circle : Icons.circle_outlined,
            size: 9,
            color: color,
          ),
          const SizedBox(width: 6),
          Text(
            isOpen ? 'Đang mở' : 'Đã đóng',
            style: Theme.of(context).textTheme.labelSmall
                ?.copyWith(color: color, fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}

String _memberInitials(String? fullName, String fallbackId) {
  final parts = (fullName ?? '').trim().split(RegExp(r'\s+'));
  final words = parts.where((part) => part.isNotEmpty).toList();
  if (words.isEmpty) {
    return fallbackId.characters.take(2).toString().toUpperCase();
  }
  if (words.length == 1) {
    return words.first.characters.take(2).toString().toUpperCase();
  }
  return '${words.first.characters.first}${words.last.characters.first}'
      .toUpperCase();
}

class _RoomOverview extends ConsumerWidget {
  final StudyRoom room;
  final String? currentUserId;

  const _RoomOverview({required this.room, required this.currentUserId});

  Future<void> _refreshMembers(WidgetRef ref) async {
    ref.invalidate(roomMembersProvider(room.id));
    try {
      await ref.read(roomMembersProvider(room.id).future);
    } catch (_) {
      // The provider exposes the error state in the overview.
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final membersAsync = ref.watch(roomMembersProvider(room.id));
    return membersAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, _) => _RoomLoadError(
        message: 'Không thể tải thành viên: $error',
        onRetry: () => ref.invalidate(roomMembersProvider(room.id)),
      ),
      data: (members) {
        final mentors = members.where((m) => m.role == 'mentor').toList();
        final mentees = members.where((m) => m.role != 'mentor').toList()
          ..sort((a, b) {
            if (a.userId == currentUserId) return -1;
            if (b.userId == currentUserId) return 1;
            return 0;
          });
        return RefreshIndicator(
          onRefresh: () => _refreshMembers(ref),
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
            children: [
              Card(
                elevation: 1,
                shadowColor: const Color(0xFF1E293B).withValues(alpha: 0.06),
                color: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                  side: const BorderSide(color: Color(0xFFE2E8F0)),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 10,
                        runSpacing: 8,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Text(
                            room.name,
                            style: Theme.of(context).textTheme.titleLarge
                                ?.copyWith(fontWeight: FontWeight.w700),
                          ),
                          _RoomStatusBadge(isOpen: room.isOpen),
                        ],
                      ),
                      if ((room.description ?? '').isNotEmpty) ...[
                        const SizedBox(height: 10),
                        Text(
                          room.description!,
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(
                                color: Theme.of(context)
                                    .colorScheme
                                    .onSurfaceVariant,
                              ),
                        ),
                      ],
                      const SizedBox(height: 16),
                      Container(
                        padding: const EdgeInsets.fromLTRB(14, 11, 8, 11),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF5F6FF),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: const Color(0xFFE1E5FF)),
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.key_outlined,
                              size: 18,
                              color: Color(0xFF5546C7),
                            ),
                            const SizedBox(width: 9),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'ROOM CODE',
                                    style: Theme.of(context)
                                        .textTheme
                                        .labelSmall
                                        ?.copyWith(
                                          color: const Color(0xFF64748B),
                                          letterSpacing: 0.8,
                                          fontWeight: FontWeight.w700,
                                        ),
                                  ),
                                  const SizedBox(height: 2),
                                  SelectableText(
                                    room.roomCode,
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleMedium
                                        ?.copyWith(
                                          color: const Color(0xFF37308A),
                                          fontWeight: FontWeight.w800,
                                          letterSpacing: 1.4,
                                        ),
                                  ),
                                ],
                              ),
                            ),
                            IconButton.filledTonal(
                              tooltip: 'Sao chép Room Code',
                              icon: const Icon(Icons.copy),
                              style: IconButton.styleFrom(
                                foregroundColor: const Color(0xFF4338A8),
                                backgroundColor: Colors.white,
                              ),
                              onPressed: () async {
                                try {
                                  await Clipboard.setData(
                                    ClipboardData(text: room.roomCode),
                                  );
                                  if (context.mounted) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text('Đã sao chép Room Code'),
                                      ),
                                    );
                                  }
                                } catch (error) {
                                  if (context.mounted) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          'Không thể sao chép mã phòng: $error',
                                        ),
                                      ),
                                    );
                                  }
                                }
                              },
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              if (currentUserId != null &&
                  mentees.any((member) => member.userId == currentUserId))
                Align(
                  alignment: Alignment.centerRight,
                  child: FilledButton.tonalIcon(
                    onPressed: () => _leaveRoom(context, ref),
                    icon: const Icon(Icons.logout),
                    label: const Text('Rời phòng'),
                  ),
                ),
              const SizedBox(height: 16),
              Text(
                'Mentor phụ trách',
                style: Theme.of(context).textTheme.titleMedium
                    ?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 8),
              if (mentors.isEmpty)
                const Card(
                  child: ListTile(
                    leading: Icon(Icons.info_outline),
                    title: Text('Thông tin Mentor chưa sẵn sàng'),
                  ),
                )
              else
                ...mentors.map(
                  (member) => _MemberTile(
                    member: member,
                    isCurrentUser: member.userId == currentUserId,
                    canManage: false,
                    onRemove: () {},
                  ),
                ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Học viên (${mentees.length})',
                      style: Theme.of(context).textTheme.titleMedium
                          ?.copyWith(fontWeight: FontWeight.w700),
                    ),
                  ),
                  if (currentUserId == room.mentorId && room.isOpen)
                    FilledButton.tonalIcon(
                      onPressed: () => _manageMembers(context, ref, members),
                      icon: const Icon(Icons.person_add_alt_1_outlined),
                      label: const Text('Mời / thêm'),
                    ),
                ],
              ),
              const SizedBox(height: 10),
              if (mentees.isEmpty)
                const Card(
                  child: ListTile(title: Text('Chưa có học viên nào')),
                ),
              ...mentees.map(
                (member) => _MemberTile(
                  member: member,
                  isCurrentUser: member.userId == currentUserId,
                  canManage:
                      currentUserId == room.mentorId &&
                      member.userId != room.mentorId,
                  onRemove: () => _removeMember(context, ref, member),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _removeMember(
    BuildContext context,
    WidgetRef ref,
    RoomMember member,
  ) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Xóa thành viên?'),
        content: Text(
          'Bạn muốn xóa ${member.fullName ?? 'thành viên này'} khỏi phòng?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Hủy'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Xóa'),
          ),
        ],
      ),
    );
    if (confirm != true || !context.mounted) return;
    final requesterId = currentUserId;
    if (requesterId == null) return;
    try {
      await ref
          .read(roomMatchingRepositoryProvider)
          .removeMember(
            roomId: room.id,
            userId: member.userId,
            requestedById: requesterId,
          );
      if (!context.mounted) return;
      ref.invalidate(roomMembersProvider(room.id));
      ref.invalidate(myRoomsProvider(requesterId));
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            '${member.fullName ?? 'Thành viên'} đã được xóa khỏi phòng',
          ),
        ),
      );
    } catch (error) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Không thể xóa thành viên: $error')),
        );
      }
    }
  }

  Future<void> _leaveRoom(BuildContext context, WidgetRef ref) async {
    final userId = currentUserId;
    if (userId == null) return;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Rời phòng học?'),
        content: const Text('Bạn sẽ không còn thấy phòng này trong danh sách.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Ở lại'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Rời phòng'),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;
    try {
      await ref
          .read(roomMatchingRepositoryProvider)
          .leaveRoom(roomId: room.id, userId: userId);
      if (!context.mounted) return;
      ref.invalidate(roomMembersProvider(room.id));
      ref.invalidate(myRoomsProvider(userId));
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Đã rời phòng học')));
      Navigator.of(context).pop();
    } catch (error) {
      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Không thể rời phòng: $error')));
      }
    }
  }

  Future<List<CompatibilityMatch>> _loadRoomCandidates(WidgetRef ref) async {
    final registrations = await ref.read(myRegistrationsProvider.future);
    ProgramRegistration? mentorRegistration;
    for (final registration in registrations) {
      if (registration.userId == room.mentorId &&
          registration.courseId == room.courseId &&
          registration.role == 'mentor') {
        mentorRegistration = registration;
        break;
      }
    }
    if (mentorRegistration == null) {
      throw StateError('Không tìm thấy đăng ký Mentor cho học phần này');
    }
    return ref
        .read(roomMatchingRepositoryProvider)
        .getMatches(current: mentorRegistration);
  }

  Future<void> _manageMembers(
    BuildContext context,
    WidgetRef ref,
    List<RoomMember> members,
  ) async {
    var candidatesFuture = _loadRoomCandidates(ref);
    var submittingUserId = '';
    var actionError = '';
    final memberIds = members.map((member) => member.userId).toSet();
    final result = await showDialog<String>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('Mời hoặc thêm Mentee'),
          content: SizedBox(
            width: 420,
            child: FutureBuilder<List<CompatibilityMatch>>(
              future: candidatesFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const SizedBox(
                    height: 160,
                    child: Center(child: CircularProgressIndicator()),
                  );
                }
                if (snapshot.hasError) {
                  return Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Không thể tải danh sách Mentee: ${snapshot.error}',
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 12),
                      OutlinedButton.icon(
                        onPressed: () => setDialogState(
                          () => candidatesFuture = _loadRoomCandidates(ref),
                        ),
                        icon: const Icon(Icons.refresh),
                        label: const Text('Thử lại'),
                      ),
                    ],
                  );
                }
                final candidates = (snapshot.data ?? const [])
                    .where((candidate) => !memberIds.contains(candidate.userId))
                    .toList();
                if (candidates.isEmpty) {
                  return const SizedBox(
                    height: 120,
                    child: Center(
                      child: Text('Không có Mentee phù hợp để thêm'),
                    ),
                  );
                }
                return SizedBox(
                  height: 420,
                  child: ListView(
                    shrinkWrap: true,
                    children: [
                      for (final candidate in candidates)
                        Card(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 8,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  candidate.fullName,
                                  style: Theme.of(context).textTheme.titleSmall
                                      ?.copyWith(fontWeight: FontWeight.w600),
                                ),
                                Text(
                                  '${candidate.percentage}% phù hợp',
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                                const SizedBox(height: 6),
                                Wrap(
                                  spacing: 8,
                                  children: [
                                    TextButton.icon(
                                      onPressed: submittingUserId.isNotEmpty
                                          ? null
                                          : () => _submitMemberAction(
                                              dialogContext: dialogContext,
                                              setDialogState: setDialogState,
                                              ref: ref,
                                              candidate: candidate,
                                              invite: true,
                                              onSubmitting: (value) =>
                                                  submittingUserId = value,
                                              onError: (value) =>
                                                  actionError = value,
                                            ),
                                      icon: submittingUserId == candidate.userId
                                          ? const SizedBox(
                                              width: 16,
                                              height: 16,
                                              child: CircularProgressIndicator(
                                                strokeWidth: 2,
                                              ),
                                            )
                                          : const Icon(Icons.mail_outline),
                                      label: const Text('Gửi lời mời'),
                                    ),
                                    TextButton.icon(
                                      onPressed: submittingUserId.isNotEmpty
                                          ? null
                                          : () => _submitMemberAction(
                                              dialogContext: dialogContext,
                                              setDialogState: setDialogState,
                                              ref: ref,
                                              candidate: candidate,
                                              invite: false,
                                              onSubmitting: (value) =>
                                                  submittingUserId = value,
                                              onError: (value) =>
                                                  actionError = value,
                                            ),
                                      icon: const Icon(
                                        Icons.person_add_alt_1_outlined,
                                      ),
                                      label: const Text('Thêm trực tiếp'),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      if (actionError.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.all(8),
                          child: Text(
                            actionError,
                            style: TextStyle(
                              color: Theme.of(context).colorScheme.error,
                            ),
                          ),
                        ),
                    ],
                  ),
                );
              },
            ),
          ),
          actions: [
            TextButton(
              onPressed: submittingUserId.isNotEmpty
                  ? null
                  : () => Navigator.pop(dialogContext),
              child: const Text('Đóng'),
            ),
          ],
        ),
      ),
    );
    if (result == null || !context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          result == 'invited'
              ? 'Đã gửi lời mời Mentee'
              : 'Đã thêm Mentee vào phòng',
        ),
      ),
    );
  }

  Future<void> _submitMemberAction({
    required BuildContext dialogContext,
    required StateSetter setDialogState,
    required WidgetRef ref,
    required CompatibilityMatch candidate,
    required bool invite,
    required ValueChanged<String> onSubmitting,
    required ValueChanged<String> onError,
  }) async {
    setDialogState(() {
      onSubmitting(candidate.userId);
      onError('');
    });
    try {
      final repository = ref.read(roomMatchingRepositoryProvider);
      if (invite) {
        await repository.sendInvitation(
          roomId: room.id,
          senderId: currentUserId!,
          receiverId: candidate.userId,
        );
      } else {
        await repository.addMember(
          roomId: room.id,
          userId: candidate.userId,
          role: 'mentee',
          addedById: currentUserId!,
        );
      }
      if (!dialogContext.mounted) return;
      ref.invalidate(roomMembersProvider(room.id));
      ref.invalidate(myInvitationsProvider(currentUserId!));
      Navigator.pop(dialogContext, invite ? 'invited' : 'added');
    } catch (error) {
      if (!dialogContext.mounted) return;
      setDialogState(() {
        onSubmitting('');
        onError(
          'Không thể ${invite ? 'gửi lời mời' : 'thêm thành viên'}: $error',
        );
      });
    }
  }
}

class _MemberTile extends StatelessWidget {
  final RoomMember member;
  final bool isCurrentUser;
  final bool canManage;
  final VoidCallback onRemove;

  const _MemberTile({
    required this.member,
    this.isCurrentUser = false,
    required this.canManage,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    final isMentor = member.role == 'mentor';
    final colorScheme = Theme.of(context).colorScheme;
    return Card(
      elevation: 1,
      shadowColor: const Color(0xFF1E293B).withValues(alpha: 0.04),
      margin: const EdgeInsets.only(bottom: 8),
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(
          color: isCurrentUser
              ? colorScheme.primary.withValues(alpha: 0.35)
              : const Color(0xFFE2E8F0),
        ),
      ),
      color: isCurrentUser ? const Color(0xFFF7F7FF) : Colors.white,
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
        leading: CircleAvatar(
          radius: 22,
          backgroundColor: isMentor
              ? const Color(0xFFEDEBFF)
              : const Color(0xFFE5F5F2),
          child: Text(
            _memberInitials(member.fullName, member.userId),
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
              color: isMentor
                  ? const Color(0xFF5546C7)
                  : const Color(0xFF087F70),
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        title: Wrap(
          spacing: 7,
          runSpacing: 5,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(
              member.fullName ?? member.userId,
              style: isCurrentUser
                  ? const TextStyle(fontWeight: FontWeight.bold)
                  : null,
            ),
            if (isCurrentUser)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                decoration: BoxDecoration(
                  color: const Color(0xFFEDEBFF),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text(
                  'Bạn',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF4338A8),
                  ),
                ),
              ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: isMentor
                    ? const Color(0xFFEDEBFF)
                    : const Color(0xFFE5F5F2),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                isMentor ? 'Mentor' : 'Mentee',
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: isMentor
                      ? const Color(0xFF5546C7)
                      : const Color(0xFF087F70),
                ),
              ),
            ),
          ],
        ),
        subtitle: member.studentId == null
            ? null
            : Text('MSV: ${member.studentId}'),
        trailing: canManage
            ? IconButton(
                tooltip: 'Xóa thành viên',
                onPressed: onRemove,
                icon: const Icon(Icons.person_remove_outlined),
              )
            : null,
      ),
    );
  }
}

class _RoomLoadError extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const _RoomLoadError({required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.cloud_off_outlined, size: 36),
            const SizedBox(height: 12),
            Text(message, textAlign: TextAlign.center),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh),
              label: const Text('Thử lại'),
            ),
          ],
        ),
      ),
    );
  }
}
