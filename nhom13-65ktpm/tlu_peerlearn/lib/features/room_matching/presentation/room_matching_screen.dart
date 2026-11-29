import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/widgets/responsive_container.dart';
import '../../auth_profile/data/auth_repository.dart';
import '../../auth_profile/data/registration_repository.dart';
import '../../auth_profile/domain/program_registration.dart';
import '../data/room_matching_repository.dart';
import '../domain/compatibility_match.dart';
import '../domain/room_invitation.dart';
import '../domain/study_room.dart';
import 'study_room_detail_screen.dart';

class RoomMatchingScreen extends ConsumerStatefulWidget {
  const RoomMatchingScreen({super.key});

  @override
  ConsumerState<RoomMatchingScreen> createState() => _RoomMatchingScreenState();
}

class _MatchScore extends StatelessWidget {
  final String label;
  final double score;
  final IconData icon;

  const _MatchScore({
    required this.label,
    required this.score,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final safeScore = score.isFinite ? score.clamp(0.0, 1.0).toDouble() : 0.0;
    final theme = Theme.of(context);
    final color = switch (label) {
      'Thời gian' => const Color(0xFF4F46E5),
      'Học thuật' => const Color(0xFF0F9B8E),
      _ => const Color(0xFF7C5CE7),
    };
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          Icon(icon, size: 16, color: color),
          const SizedBox(width: 9),
          SizedBox(
            width: 88,
            child: Text(
              label,
              style: theme.textTheme.bodySmall?.copyWith(
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(
                value: safeScore,
                minHeight: 7,
                color: color,
                backgroundColor: color.withValues(alpha: 0.12),
              ),
            ),
          ),
          const SizedBox(width: 8),
          SizedBox(
            width: 38,
            child: Text(
              '${(safeScore * 100).round()}%',
              textAlign: TextAlign.end,
              style: theme.textTheme.labelSmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

String _personInitials(String name) {
  final parts = name
      .trim()
      .split(RegExp(r'\s+'))
      .where((part) => part.isNotEmpty);
  if (parts.isEmpty) return '?';
  final words = parts.toList();
  if (words.length == 1) {
    return words.first.characters.take(2).toString().toUpperCase();
  }
  return '${words.first.characters.first}${words.last.characters.first}'
      .toUpperCase();
}

class _InfoBadge extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const _InfoBadge({
    required this.icon,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.09),
        borderRadius: BorderRadius.circular(9),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: color),
          const SizedBox(width: 5),
          Text(
            label,
            style: Theme.of(context).textTheme.labelSmall
                ?.copyWith(color: color, fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}

class _RoomMatchingScreenState extends ConsumerState<RoomMatchingScreen> {
  String? _selectedRegistrationId;
  String? _matchesRegistrationId;
  final Map<String, Color> _roomColors = {};
  final Set<String> _workingMatchIds = {};
  Future<List<CompatibilityMatch>>? _matchesFuture;
  bool _isCreatingRoom = false;
  bool _isJoiningRoom = false;

  ProgramRegistration? _selectedRegistration(
    List<ProgramRegistration> registrations,
  ) {
    for (final registration in registrations) {
      if (registration.id == _selectedRegistrationId) return registration;
    }
    return registrations.isEmpty ? null : registrations.first;
  }

  void _loadMatches(ProgramRegistration registration) {
    setState(() {
      _selectedRegistrationId = registration.id;
      _matchesRegistrationId = registration.id;
      _matchesFuture = ref
          .read(roomMatchingRepositoryProvider)
          .getMatches(current: registration);
    });
  }

  Future<void> _refreshMatches(ProgramRegistration registration) async {
    final future = ref
        .read(roomMatchingRepositoryProvider)
        .getMatches(current: registration);
    setState(() {
      _selectedRegistrationId = registration.id;
      _matchesRegistrationId = registration.id;
      _matchesFuture = future;
    });
    try {
      await future;
    } catch (_) {
      // FutureBuilder renders the error state.
    }
  }

  Future<void> _createRoom(
    String mentorId,
    ProgramRegistration registration,
  ) async {
    final name = TextEditingController();
    final description = TextEditingController();
    Color selectedColor = const Color(0xFF1976D2);
    final palette = [
      const Color(0xFF1976D2),
      const Color(0xFF3949AB),
      const Color(0xFF00897B),
      const Color(0xFF2E7D32),
      const Color(0xFFEF6C00),
      const Color(0xFF7B1FA2),
    ];

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          title: Row(
            children: [
              CircleAvatar(
                backgroundColor: selectedColor.withValues(alpha: 0.15),
                child: Icon(Icons.add_home_work_outlined, color: selectedColor),
              ),
              const SizedBox(width: 10),
              const Text('Tạo phòng học', style: TextStyle(fontSize: 18)),
            ],
          ),
          content: SizedBox(
            width: 400,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(
                  controller: name,
                  decoration: const InputDecoration(
                    labelText: 'Tên phòng',
                    hintText: 'VD: Nhóm Ôn Tập 01',
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: description,
                  maxLines: 2,
                  decoration: const InputDecoration(
                    labelText: 'Mô tả',
                    hintText: 'Mục tiêu học tập, lịch dự kiến...',
                  ),
                ),
                const SizedBox(height: 14),
                const Text(
                  'Chọn màu badge phòng',
                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 10,
                  children: palette.map((c) {
                    final isSelected = c == selectedColor;
                    return InkWell(
                      onTap: () => setDialogState(() => selectedColor = c),
                      borderRadius: BorderRadius.circular(20),
                      child: Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: c,
                          shape: BoxShape.circle,
                          border: isSelected
                              ? Border.all(color: Colors.black87, width: 2.5)
                              : null,
                        ),
                        child: isSelected
                            ? const Icon(
                                Icons.check,
                                color: Colors.white,
                                size: 18,
                              )
                            : null,
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Hủy'),
            ),
            FilledButton(
              style: FilledButton.styleFrom(backgroundColor: selectedColor),
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Tạo phòng'),
            ),
          ],
        ),
      ),
    );
    if (confirmed != true) {
      name.dispose();
      description.dispose();
      return;
    }
    if (name.text.trim().isEmpty) {
      _showMessage('Vui lòng nhập tên phòng');
      name.dispose();
      description.dispose();
      return;
    }
    setState(() => _isCreatingRoom = true);
    try {
      final room = await ref
          .read(roomMatchingRepositoryProvider)
          .createRoom(
            courseId: registration.courseId,
            mentorId: mentorId,
            name: name.text,
            description: description.text,
          );
      ref.invalidate(myRoomsProvider(mentorId));
      if (mounted) _openRoom(room);
    } catch (error) {
      _showMessage('Không thể tạo phòng: $error');
    } finally {
      name.dispose();
      description.dispose();
      if (mounted) setState(() => _isCreatingRoom = false);
    }
  }

  Future<void> _joinRoom(String userId) async {
    final code = TextEditingController();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Tham gia phòng học'),
        content: TextField(
          controller: code,
          textCapitalization: TextCapitalization.characters,
          decoration: const InputDecoration(labelText: 'Room Code'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Hủy'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Tham gia'),
          ),
        ],
      ),
    );
    if (confirmed != true || code.text.trim().isEmpty) {
      code.dispose();
      return;
    }
    setState(() => _isJoiningRoom = true);
    try {
      final room = await ref
          .read(roomMatchingRepositoryProvider)
          .joinRoomByCode(roomCode: code.text, userId: userId);
      ref.invalidate(myRoomsProvider(userId));
      if (mounted) _openRoom(room);
    } catch (error) {
      _showMessage('Không thể tham gia phòng: $error');
    } finally {
      code.dispose();
      if (mounted) setState(() => _isJoiningRoom = false);
    }
  }

  Future<void> _sendInvitation({
    required String userId,
    required ProgramRegistration current,
    required CompatibilityMatch match,
  }) async {
    if (_workingMatchIds.contains(match.userId)) return;
    setState(() => _workingMatchIds.add(match.userId));
    try {
      final repository = ref.read(roomMatchingRepositoryProvider);
      final rooms = current.role == 'mentor'
          ? await repository.getOpenRoomsForMentor(
              mentorId: userId,
              courseId: current.courseId,
            )
          : await repository.getOpenRoomsForMentor(
              mentorId: match.userId,
              courseId: current.courseId,
            );
      if (rooms.isEmpty) {
        _showMessage(
          current.role == 'mentor'
              ? 'Vui lòng mở phòng học cho học phần này trước khi mời học viên vào phòng.'
              : 'Mentor này chưa mở phòng học nào cho học phần này.',
        );
        return;
      }
      if (!mounted) return;
      final room = await showDialog<StudyRoom>(
        context: context,
        builder: (context) => AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          title: Row(
            children: [
              Icon(
                Icons.meeting_room_outlined,
                color: Theme.of(context).colorScheme.primary,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  current.role == 'mentor'
                      ? 'Chọn phòng để mời'
                      : 'Chọn phòng để xin tham gia',
                  style: const TextStyle(fontSize: 17),
                ),
              ),
            ],
          ),
          content: SizedBox(
            width: 360,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: rooms
                  .map(
                    (room) => Card(
                      margin: const EdgeInsets.only(bottom: 8),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: Theme.of(context)
                              .colorScheme
                              .primaryContainer,
                          child: Icon(
                            Icons.groups_outlined,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                        ),
                        title: Text(
                          room.name,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        subtitle: Text('Mã phòng: ${room.roomCode}'),
                        trailing: const Icon(Icons.chevron_right),
                        onTap: () => Navigator.pop(context, room),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Đóng'),
            ),
          ],
        ),
      );
      if (room == null || !mounted) return;
      if (current.role == 'mentor') {
        await repository.sendInvitation(
          roomId: room.id,
          senderId: userId,
          receiverId: match.userId,
        );
      } else {
        await repository.requestToJoin(roomId: room.id, menteeId: userId);
      }
      _showMessage(
        current.role == 'mentor'
            ? 'Đã gửi lời mời thành công'
            : 'Đã gửi yêu cầu tham gia thành công',
      );
      ref.invalidate(myInvitationsProvider(userId));
    } catch (error) {
      _showMessage('Không thể gửi lời mời: $error');
    } finally {
      if (mounted) setState(() => _workingMatchIds.remove(match.userId));
    }
  }

  void _openRoom(StudyRoom room) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => StudyRoomDetailScreen(roomId: room.id),
      ),
    );
  }

  void _showMessage(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        content: Text(message),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final profileAsync = ref.watch(currentProfileProvider);
    final registrationsAsync = ref.watch(myRegistrationsProvider);
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: const Color(0xFFF4F6FB),
        appBar: AppBar(
          title: const Text('Gợi ý kết nối & Phòng học'),
          bottom: const TabBar(
            isScrollable: true,
            tabAlignment: TabAlignment.center,
            indicatorSize: TabBarIndicatorSize.label,
            indicatorWeight: 3,
            dividerColor: Color(0xFFE7EAF2),
            labelColor: Color(0xFF4338A8),
            unselectedLabelColor: Color(0xFF64748B),
            labelStyle: TextStyle(fontWeight: FontWeight.w700),
            tabs: [
              Tab(
                icon: Icon(Icons.auto_awesome_outlined, size: 18),
                text: 'Gợi ý',
              ),
              Tab(icon: Icon(Icons.mail_outline, size: 18), text: 'Lời mời'),
              Tab(
                icon: Icon(Icons.meeting_room_outlined, size: 18),
                text: 'Phòng học',
              ),
            ],
          ),
          actions: [
            if (profileAsync.value != null)
              IconButton.filledTonal(
                tooltip: 'Tham gia bằng mã phòng',
                style: IconButton.styleFrom(
                  foregroundColor: const Color(0xFF4338A8),
                  backgroundColor: const Color(0xFFEDEBFF),
                ),
                onPressed: _isJoiningRoom
                    ? null
                    : () => _joinRoom(profileAsync.value!.id),
                icon: _isJoiningRoom
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.vpn_key),
              ),
          ],
        ),
        body: profileAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, _) => Center(child: Text('Lỗi hồ sơ: $error')),
          data: (profile) {
            if (profile == null) {
              return const Center(child: Text('Vui lòng đăng nhập'));
            }
            return registrationsAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, _) => Center(child: Text('Lỗi đăng ký: $error')),
              data: (registrations) => ResponsiveContainer(
                maxWidth: 960,
                padding: EdgeInsets.zero,
                child: TabBarView(
                  children: [
                    _buildMatches(profile.id, registrations),
                    _buildInvitations(profile.id),
                    _buildRooms(profile.id),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildMatches(String userId, List<ProgramRegistration> registrations) {
    if (registrations.isEmpty) {
      return const Center(
        child: Text('Đăng ký học phần và vai trò để xem gợi ý kết nối'),
      );
    }
    final registration = _selectedRegistration(registrations)!;
    if (_matchesRegistrationId != registration.id) {
      _selectedRegistrationId = registration.id;
      _matchesRegistrationId = registration.id;
      _matchesFuture = ref
          .read(roomMatchingRepositoryProvider)
          .getMatches(current: registration);
    }
    final hasMentorRole = registrations.any(
      (item) => item.courseId == registration.courseId && item.role == 'mentor',
    );
    final myRooms =
        ref.watch(myRoomsProvider(userId)).value ?? const <StudyRoom>[];
    final alreadyInCourseRoom =
        registration.role == 'mentee' &&
        myRooms.any((room) => room.courseId == registration.courseId);
    final invitations =
        ref.watch(myInvitationsProvider(userId)).value ??
        const <RoomInvitation>[];
    final courseLabel = [
      if ((registration.courseCode ?? '').isNotEmpty) registration.courseCode!,
      if ((registration.courseName ?? '').isNotEmpty) registration.courseName!,
    ].join(' · ');

    return RefreshIndicator(
      onRefresh: () => _refreshMatches(registration),
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Tìm người học phù hợp',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Kết nối dựa trên lịch rảnh, nền tảng học thuật và sức chứa.',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          Card(
            elevation: 0,
            margin: EdgeInsets.zero,
            color: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: const BorderSide(color: Color(0xFFE2E8F0)),
            ),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(14, 8, 14, 12),
              child: DropdownButtonFormField<String>(
                initialValue: registration.id,
                decoration: const InputDecoration(
                  labelText: 'Học phần',
                  prefixIcon: Icon(Icons.menu_book_outlined),
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  filled: false,
                ),
                items: registrations.map((item) {
                  final label = [
                    if ((item.courseCode ?? '').isNotEmpty) item.courseCode!,
                    if ((item.courseName ?? '').isNotEmpty) item.courseName!,
                  ].join(' - ');
                  return DropdownMenuItem(
                    value: item.id,
                    child: Text(
                      label.isEmpty ? item.courseId : label,
                      overflow: TextOverflow.ellipsis,
                    ),
                  );
                }).toList(),
                onChanged: (id) {
                  if (id == null) return;
                  final next = registrations.firstWhere(
                    (item) => item.id == id,
                  );
                  _loadMatches(next);
                },
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            elevation: 0,
            margin: EdgeInsets.zero,
            color: alreadyInCourseRoom
                ? const Color(0xFFEAF7F4)
                : const Color(0xFFEEF2FF),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
              side: BorderSide(
                color: alreadyInCourseRoom
                    ? const Color(0xFFBDE7DC)
                    : const Color(0xFFDCE3FF),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              child: Row(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.8),
                      borderRadius: BorderRadius.circular(11),
                    ),
                    child: Icon(
                      alreadyInCourseRoom
                          ? Icons.check_circle_outline
                          : registration.role == 'mentor'
                          ? Icons.school_outlined
                          : Icons.person_outline,
                      size: 20,
                      color: alreadyInCourseRoom
                          ? const Color(0xFF0F8A72)
                          : const Color(0xFF4F46E5),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      registration.role == 'mentor'
                          ? 'Vai trò của bạn: Mentor — Gợi ý Mentee phù hợp để mời vào phòng'
                          : alreadyInCourseRoom
                          ? 'Bạn đã tham gia phòng học cho học phần này'
                          : 'Vai trò của bạn: Mentee — Gợi ý Mentor phù hợp để xin vào phòng',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          if (hasMentorRole)
            Align(
              alignment: Alignment.centerRight,
              child: FilledButton.tonalIcon(
                onPressed: _isCreatingRoom
                    ? null
                    : () => _createRoom(userId, registration),
                icon: _isCreatingRoom
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.add),
                label: Text(_isCreatingRoom ? 'Đang tạo...' : 'Tạo phòng'),
              ),
            ),
          FutureBuilder<List<CompatibilityMatch>>(
            future: _matchesFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Padding(
                  padding: EdgeInsets.all(32),
                  child: Center(child: CircularProgressIndicator()),
                );
              }
              if (snapshot.hasError) {
                return Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        const Icon(Icons.cloud_off_outlined, size: 32),
                        const SizedBox(height: 8),
                        Text(
                          'Không thể tải gợi ý: ${snapshot.error}',
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 8),
                        OutlinedButton.icon(
                          onPressed: () => _refreshMatches(registration),
                          icon: const Icon(Icons.refresh),
                          label: const Text('Thử lại'),
                        ),
                      ],
                    ),
                  ),
                );
              }
              final matches = snapshot.data ?? const <CompatibilityMatch>[];
              if (matches.isEmpty) {
                return Card(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      children: [
                        Icon(
                          Icons.people_outline,
                          size: 36,
                          color: Theme.of(context).colorScheme.outline,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Chưa có người học phù hợp cho học phần này',
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                );
              }
              return Column(
                children: matches.map((match) {
                  final isWorking = _workingMatchIds.contains(match.userId);
                  final hasPendingInvitation = invitations.any(
                    (invitation) =>
                        invitation.status == 'pending' &&
                        ((invitation.senderId == userId &&
                                invitation.receiverId == match.userId) ||
                            (invitation.receiverId == userId &&
                                invitation.senderId == match.userId)),
                  );
                  final matchCourseLabel = [
                    if ((match.courseCode ?? registration.courseCode ?? '')
                        .isNotEmpty)
                      match.courseCode ?? registration.courseCode!,
                    if ((match.courseName ?? registration.courseName ?? '')
                        .isNotEmpty)
                      match.courseName ?? registration.courseName!,
                  ].join(' · ');
                  final theme = Theme.of(context);
                  final colorScheme = theme.colorScheme;

                  return Card(
                    elevation: 1,
                    color: Colors.white,
                    margin: const EdgeInsets.only(bottom: 12),
                    shadowColor: const Color(0xFF1E293B)
                        .withValues(alpha: 0.06),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                      side: const BorderSide(color: Color(0xFFE2E8F0)),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(18),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Row(
                            children: [
                              CircleAvatar(
                                radius: 23,
                                backgroundColor: match.role == 'mentor'
                                    ? const Color(0xFFEDEBFF)
                                    : const Color(0xFFE5F5F2),
                                child: Text(
                                  _personInitials(match.fullName),
                                  style: theme.textTheme.labelLarge?.copyWith(
                                    color: match.role == 'mentor'
                                        ? const Color(0xFF5546C7)
                                        : const Color(0xFF087F70),
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      match.fullName,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: theme.textTheme.titleMedium
                                          ?.copyWith(
                                            fontWeight: FontWeight.w600,
                                          ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      match.role == 'mentor'
                                          ? 'MENTOR'
                                          : 'MENTEE',
                                      style: theme.textTheme.labelSmall
                                          ?.copyWith(
                                            color: match.role == 'mentor'
                                                ? const Color(0xFF5546C7)
                                                : const Color(0xFF087F70),
                                            fontWeight: FontWeight.w700,
                                            letterSpacing: 0.7,
                                          ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 7,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFEEF0FF),
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: const Color(0xFFDCDFFF),
                                  ),
                                ),
                                child: Text(
                                  '${match.percentage}% phù hợp',
                                  style: theme.textTheme.labelLarge?.copyWith(
                                    color: const Color(0xFF4338A8),
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              Icon(
                                Icons.menu_book_outlined,
                                size: 17,
                                color: const Color(0xFF64748B),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  matchCourseLabel.isNotEmpty
                                      ? matchCourseLabel
                                      : (courseLabel.isNotEmpty
                                            ? courseLabel
                                            : registration.courseId),
                                  style: theme.textTheme.bodySmall,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 14),
                          Divider(
                            height: 1,
                            color: colorScheme.outlineVariant.withValues(
                              alpha: 0.65,
                            ),
                          ),
                          const SizedBox(height: 10),
                          _MatchScore(
                            label: 'Thời gian',
                            score: match.timeScore,
                            icon: Icons.schedule_outlined,
                          ),
                          _MatchScore(
                            label: 'Học thuật',
                            score: match.academicScore,
                            icon: Icons.auto_awesome_outlined,
                          ),
                          _MatchScore(
                            label: 'Sức chứa',
                            score: match.capacityScore,
                            icon: Icons.groups_outlined,
                          ),
                          const SizedBox(height: 12),
                          if (alreadyInCourseRoom)
                            Align(
                              alignment: Alignment.centerRight,
                              child: Chip(
                                avatar: const Icon(Icons.check_circle_outline),
                                label: Text(
                                  myRooms.any(
                                        (room) =>
                                            room.courseId ==
                                                registration.courseId &&
                                            room.mentorId == match.userId,
                                      )
                                      ? 'Đã tham gia phòng của Mentor này'
                                      : 'Đã tham gia phòng học phần này',
                                ),
                              ),
                            )
                          else if (hasPendingInvitation)
                            const Align(
                              alignment: Alignment.centerRight,
                              child: Chip(
                                avatar: Icon(Icons.hourglass_top),
                                label: Text('Đang chờ phản hồi'),
                              ),
                            )
                          else
                            Align(
                              alignment: Alignment.centerRight,
                              child: FilledButton.tonalIcon(
                                onPressed: isWorking
                                    ? null
                                    : () => _sendInvitation(
                                        userId: userId,
                                        current: registration,
                                        match: match,
                                      ),
                                icon: isWorking
                                    ? const SizedBox(
                                        width: 18,
                                        height: 18,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                        ),
                                      )
                                    : const Icon(Icons.send_outlined),
                                label: Text(
                                  isWorking
                                      ? 'Đang gửi...'
                                      : registration.role == 'mentor'
                                      ? 'Mời vào phòng'
                                      : 'Xin tham gia phòng',
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildInvitations(String userId) {
    final invitationAsync = ref.watch(myInvitationsProvider(userId));
    return invitationAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, _) => Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.cloud_off_outlined, size: 36),
              const SizedBox(height: 10),
              Text(
                'Không thể tải lời mời: $error',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 10),
              OutlinedButton.icon(
                onPressed: () => ref.invalidate(myInvitationsProvider(userId)),
                icon: const Icon(Icons.refresh),
                label: const Text('Thử lại'),
              ),
            ],
          ),
        ),
      ),
      data: (invitations) {
        if (invitations.isEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 58,
                    height: 58,
                    decoration: BoxDecoration(
                      color: const Color(0xFFEEF0FF),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: const Icon(
                      Icons.mark_email_unread_outlined,
                      color: Color(0xFF5546C7),
                      size: 28,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    'Chưa có lời mời nào',
                    style: Theme.of(context).textTheme.titleMedium
                        ?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Lời mời và yêu cầu tham gia sẽ hiển thị tại đây.',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          );
        }
        final userIds = invitations
            .expand((i) => [i.senderId, i.receiverId])
            .toSet()
            .toList();
        return FutureBuilder<Map<String, String>>(
          future: _fetchProfileNames(userIds),
          builder: (context, nameSnap) {
            final names = nameSnap.data ?? const {};
            return ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
              children: invitations.map((invitation) {
                final isIncoming = invitation.receiverId == userId;
                final targetId = isIncoming
                    ? invitation.senderId
                    : invitation.receiverId;
                final targetName = names[targetId] ?? 'Thành viên';
                final pending = invitation.status == 'pending';
                final statusLabel = switch (invitation.status) {
                  'pending' => 'Đang chờ',
                  'accepted' => 'Đã chấp nhận',
                  'rejected' => 'Đã từ chối',
                  _ => invitation.status,
                };
                final statusColor = switch (invitation.status) {
                  'pending' => const Color(0xFFB76A12),
                  'accepted' => const Color(0xFF0F8A72),
                  'rejected' => const Color(0xFFBE4455),
                  _ => const Color(0xFF64748B),
                };
                return Card(
                  elevation: 1,
                  color: Colors.white,
                  shadowColor: const Color(0xFF1E293B).withValues(alpha: 0.05),
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                    side: const BorderSide(color: Color(0xFFE2E8F0)),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    leading: CircleAvatar(
                      backgroundColor: statusColor.withValues(alpha: 0.15),
                      child: Icon(
                        isIncoming
                            ? Icons.move_to_inbox_outlined
                            : Icons.send_outlined,
                        color: statusColor,
                      ),
                    ),
                    title: Text(
                      invitation.roomName ?? 'Phòng học',
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Wrap(
                        spacing: 8,
                        runSpacing: 4,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Text(
                            '${isIncoming ? 'Từ' : 'Gửi tới'}: $targetName',
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: statusColor.withValues(alpha: 0.14),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              statusLabel,
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                                color: statusColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    trailing: isIncoming && pending
                        ? Wrap(
                            children: [
                              IconButton(
                                tooltip: 'Từ chối',
                                onPressed: () =>
                                    _respond(userId, invitation, false),
                                icon: const Icon(Icons.close),
                              ),
                              IconButton(
                                tooltip: 'Chấp nhận',
                                onPressed: () =>
                                    _respond(userId, invitation, true),
                                icon: const Icon(Icons.check),
                              ),
                            ],
                          )
                        : null,
                  ),
                );
              }).toList(),
            );
          },
        );
      },
    );
  }

  Future<void> _respond(
    String userId,
    RoomInvitation invitation,
    bool accept,
  ) async {
    try {
      await ref
          .read(roomMatchingRepositoryProvider)
          .respondToInvitation(
            invitationId: invitation.id,
            responderId: userId,
            accept: accept,
          );
      ref.invalidate(myInvitationsProvider(userId));
      ref.invalidate(myRoomsProvider(userId));
      _showMessage(accept ? 'Đã chấp nhận lời mời' : 'Đã từ chối lời mời');
    } catch (error) {
      _showMessage('Không thể xử lý lời mời: $error');
    }
  }

  Widget _buildRooms(String userId) {
    final roomsAsync = ref.watch(myRoomsProvider(userId));
    return roomsAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, _) => Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.cloud_off_outlined, size: 36),
              const SizedBox(height: 10),
              Text(
                'Không thể tải phòng học: $error',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 10),
              OutlinedButton.icon(
                onPressed: () => ref.invalidate(myRoomsProvider(userId)),
                icon: const Icon(Icons.refresh),
                label: const Text('Thử lại'),
              ),
            ],
          ),
        ),
      ),
      data: (rooms) {
        return RefreshIndicator(
          onRefresh: () async {
            ref.invalidate(myRoomsProvider(userId));
            try {
              await ref.read(myRoomsProvider(userId).future);
            } catch (_) {
              // The provider exposes the refreshed error state.
            }
          },
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Phòng học của bạn',
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(
                            fontWeight: FontWeight.w700,
                            letterSpacing: -0.5,
                          ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      rooms.isEmpty
                          ? 'Các phòng bạn đã tham gia sẽ xuất hiện tại đây.'
                          : 'Mở phòng để tiếp tục học cùng nhóm của bạn.',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              if (rooms.isEmpty)
                Card(
                  elevation: 0,
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                    side: const BorderSide(color: Color(0xFFE2E8F0)),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(28),
                    child: Column(
                      children: [
                        Container(
                          width: 58,
                          height: 58,
                          decoration: BoxDecoration(
                            color: const Color(0xFFEEF0FF),
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: const Icon(
                            Icons.meeting_room_outlined,
                            color: Color(0xFF5546C7),
                            size: 28,
                          ),
                        ),
                        const SizedBox(height: 14),
                        Text(
                          'Bạn chưa tham gia phòng học nào',
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(fontWeight: FontWeight.w700),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 5),
                        Text(
                          'Tham gia bằng mã phòng hoặc gửi yêu cầu từ mục Gợi ý.',
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(
                                color: Theme.of(context)
                                    .colorScheme
                                    .onSurfaceVariant,
                              ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                )
              else
                ...rooms.map((room) {
                  const palette = [
                    Color(0xFF4F46E5),
                    Color(0xFF0F9B8E),
                    Color(0xFF7C5CE7),
                    Color(0xFFCA7A24),
                  ];
                  final roomColor =
                      _roomColors[room.id] ??
                      palette[room.id.hashCode.abs() % palette.length];
                  final isMentor = room.mentorId == userId;
                  return Card(
                    elevation: 1,
                    color: Colors.white,
                    shadowColor: const Color(0xFF1E293B)
                        .withValues(alpha: 0.06),
                    margin: const EdgeInsets.only(bottom: 12),
                    clipBehavior: Clip.antiAlias,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                      side: const BorderSide(color: Color(0xFFE2E8F0)),
                    ),
                    child: InkWell(
                      onTap: () => _openRoom(room),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Row(
                          children: [
                            Container(
                              width: 48,
                              height: 48,
                              decoration: BoxDecoration(
                                color: roomColor.withValues(alpha: 0.11),
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: Icon(
                                Icons.meeting_room_outlined,
                                color: roomColor,
                                size: 24,
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    room.name,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleMedium
                                        ?.copyWith(fontWeight: FontWeight.w700),
                                  ),
                                  const SizedBox(height: 8),
                                  Wrap(
                                    spacing: 8,
                                    runSpacing: 6,
                                    children: [
                                      _InfoBadge(
                                        icon: Icons.key_outlined,
                                        label: room.roomCode,
                                        color: roomColor,
                                      ),
                                      _InfoBadge(
                                        icon: room.isOpen
                                            ? Icons.lock_open_outlined
                                            : Icons.lock_outline,
                                        label: room.isOpen
                                            ? 'Đang mở'
                                            : 'Đã đóng',
                                        color: room.isOpen
                                            ? const Color(0xFF0F8A72)
                                            : const Color(0xFF64748B),
                                      ),
                                      _InfoBadge(
                                        icon: isMentor
                                            ? Icons.school_outlined
                                            : Icons.person_outline,
                                        label: isMentor ? 'Mentor' : 'Mentee',
                                        color: isMentor
                                            ? const Color(0xFF5546C7)
                                            : const Color(0xFF087F70),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 8),
                            Icon(
                              Icons.arrow_forward_ios_rounded,
                              size: 16,
                              color: Theme.of(context).colorScheme.outline,
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }),
            ],
          ),
        );
      },
    );
  }
}

Future<Map<String, String>> _fetchProfileNames(List<String> userIds) async {
  if (userIds.isEmpty) return {};
  final Map<String, String> names = {};
  for (final table in ['ck_profiles', 'profiles']) {
    try {
      final rows = await Supabase.instance.client
          .from(table)
          .select('id, full_name')
          .inFilter('id', userIds);
      for (final r in rows as List<dynamic>) {
        final id = r['id'] as String?;
        final name = r['full_name'] as String?;
        if (id != null && name != null && name.isNotEmpty) {
          names[id] = name;
        }
      }
      if (names.isNotEmpty) break;
    } catch (_) {}
  }
  return names;
}
