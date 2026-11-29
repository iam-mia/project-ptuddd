import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/gradient_header_banner.dart';
import '../../../core/widgets/playful_nav_bar.dart';
import '../../../core/widgets/responsive_container.dart';
import '../../../core/widgets/study_room_card.dart';
import '../../notifications/screens/notifications_screen.dart';
import '../../notifications/services/notification_service.dart';
import '../../room_matching/data/room_matching_repository.dart';
import '../data/auth_repository.dart';
import '../data/registration_repository.dart';

class StudentHomeScreen extends ConsumerWidget {
  const StudentHomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profileAsync = ref.watch(currentProfileProvider);
    final regsAsync = ref.watch(myRegistrationsProvider);
    final profile = profileAsync.value;

    if (profile != null) {
      NotificationService().subscribeToUser(profile.id, () {
        ref.invalidate(userNotificationsProvider(profile.id));
      });
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('TLU PeerLearn'),
        actions: [
          if (profile != null)
            Consumer(
              builder: (context, ref, _) {
                final notifs =
                    ref.watch(userNotificationsProvider(profile.id)).value ??
                        [];
                final unread = notifs.where((n) => !n.isRead).length;
                return IconButton(
                  tooltip: 'Thông báo',
                  icon: Badge(
                    isLabelVisible: unread > 0,
                    label: Text('$unread'),
                    child: const Icon(Icons.notifications_outlined),
                  ),
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) =>
                            NotificationsScreen(userId: profile.id),
                      ),
                    );
                  },
                );
              },
            ),
          IconButton(
            icon: const Icon(Icons.person_outline),
            tooltip: 'Hồ sơ cá nhân',
            onPressed: () => context.push('/profile'),
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Đăng xuất',
            onPressed: () => ref.read(authRepositoryProvider).signOut(),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(currentProfileProvider);
          ref.invalidate(myRegistrationsProvider);
        },
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: ResponsiveContainer(
            maxWidth: 960,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                GradientHeaderBanner(
                  icon: Icons.waving_hand_rounded,
                  title: 'Xin chào, ${profile?.fullName ?? 'Sinh viên'}!',
                  subtitle: profile?.studentId != null
                      ? 'MSV: ${profile!.studentId} • ${profile.className ?? 'Sinh viên TLU'}'
                      : 'Hãy cập nhật đầy đủ hồ sơ cá nhân để bắt đầu.',
                  showMascot: true,
                ),
                const SizedBox(height: 16),
                // Progress Ring Card (Aptivo Home style)
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        SizedBox(
                          width: 54,
                          height: 54,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              CircularProgressIndicator(
                                value: (regsAsync.value?.isNotEmpty == true) ? 0.65 : 0.2,
                                strokeWidth: 6,
                                backgroundColor: AppColors.creamSurface,
                                valueColor: const AlwaysStoppedAnimation<Color>(AppColors.coral),
                              ),
                              Text(
                                (regsAsync.value?.isNotEmpty == true) ? '65%' : '20%',
                                style: const TextStyle(
                                  fontWeight: FontWeight.w800,
                                  fontSize: 12,
                                  color: AppColors.inkDark,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Tiến độ học tập tuần này',
                                style: TextStyle(
                                  fontWeight: FontWeight.w800,
                                  fontSize: 14,
                                  color: AppColors.inkDark,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '${regsAsync.value?.length ?? 0} học phần đã đăng ký',
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: AppColors.inkMuted,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: AppColors.coralLight,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: const Icon(
                            Icons.auto_stories_rounded,
                            color: AppColors.coral,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            const SizedBox(height: 20),
            Text(
              'Chức năng chính',
              style: Theme.of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            GridView(
              gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 340,
                mainAxisExtent: 168,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                _ActionCard(
                  icon: Icons.app_registration,
                  title: 'Đăng ký Mentor / Mentee',
                  subtitle: 'Chọn học phần & lịch rảnh',
                  color: AppColors.subjectBlue,
                  onTap: () => context.push('/registrations'),
                ),
                _ActionCard(
                  icon: Icons.groups_outlined,
                  title: 'Phòng học & Ghép đôi',
                  subtitle: 'Tìm Mentor/Mentee, tạo & vào phòng',
                  color: AppColors.subjectMint,
                  onTap: () => context.push('/rooms'),
                ),
                _ActionCard(
                  icon: Icons.person_outline,
                  title: 'Hồ sơ cá nhân',
                  subtitle: 'Cập nhật MSV, khoa, lớp',
                  color: AppColors.subjectPurple,
                  onTap: () => context.push('/profile'),
                ),
              ],
            ),
            const SizedBox(height: 24),
            if (profile != null) ...[
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Phòng học của tôi',
                    style: Theme.of(context)
                        .textTheme
                        .titleMedium
                        ?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  TextButton(
                    onPressed: () => context.push('/rooms'),
                    child: const Text('Tìm / Tạo phòng'),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              ref.watch(myRoomsProvider(profile.id)).when(
                    data: (rooms) {
                      if (rooms.isEmpty) {
                        return Card(
                          child: ListTile(
                            leading: const Icon(Icons.meeting_room_outlined),
                            title: const Text('Bạn chưa tham gia phòng học nào'),
                            subtitle: const Text('Bấm để tìm Mentor/Mentee hoặc nhập mã phòng'),
                            trailing: const Icon(Icons.chevron_right),
                            onTap: () => context.push('/rooms'),
                          ),
                        );
                      }
                      return GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                          maxCrossAxisExtent: 260,
                          mainAxisExtent: 200,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                        ),
                        itemCount: rooms.length,
                        itemBuilder: (context, idx) {
                          final room = rooms[idx];
                          return StudyRoomCard(
                            room: room,
                            isGridTile: true,
                            onTap: () => context.push('/rooms/${room.id}'),
                          );
                        },
                      );
                    },
                    loading: () => const Center(child: CircularProgressIndicator()),
                    error: (e, _) => Text('Lỗi tải phòng học: $e'),
                  ),
              const SizedBox(height: 24),
            ],
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Học phần đã đăng ký',
                  style: Theme.of(context)
                      .textTheme
                      .titleMedium
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
                TextButton(
                  onPressed: () => context.push('/registrations'),
                  child: const Text('Đăng ký thêm'),
                ),
              ],
            ),
            const SizedBox(height: 8),
            regsAsync.when(
              data: (regs) {
                if (regs.isEmpty) {
                  return Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          const Text('Bạn chưa đăng ký học phần nào.'),
                          const SizedBox(height: 8),
                          FilledButton.tonal(
                            onPressed: () => context.push('/registrations'),
                            child: const Text('Đăng ký ngay'),
                          ),
                        ],
                      ),
                    ),
                  );
                }
                return Column(
                  children: regs.map((r) {
                    return Card(
                      child: ListTile(
                        onTap: () => context.push('/registrations', extra: r),
                        leading: Icon(
                          r.role == 'mentor'
                              ? Icons.school_outlined
                              : Icons.people_outline,
                        ),
                        title: Text(
                            '${r.courseCode ?? ''} - ${r.courseName ?? r.courseId}'),
                        subtitle: Text(
                          'Vai trò: ${r.role.toUpperCase()} • ${r.availableSlots.length} buổi rảnh',
                        ),
                        trailing: const Icon(Icons.edit_outlined, size: 20),
                      ),
                    );
                  }).toList(),
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Text('Lỗi tải đăng ký: $e'),
            ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: PlayfulNavBar(
        currentIndex: 0,
        items: const [
          PlayfulNavItem(icon: Icons.home_rounded, label: 'Trang chủ'),
          PlayfulNavItem(icon: Icons.menu_book_rounded, label: 'Phòng học'),
          PlayfulNavItem(icon: Icons.event_note_rounded, label: 'Đăng ký'),
          PlayfulNavItem(icon: Icons.person_rounded, label: 'Hồ sơ'),
        ],
        onTap: (index) {
          if (index == 1) {
            context.push('/rooms');
          } else if (index == 2) {
            context.push('/registrations');
          } else if (index == 3) {
            context.push('/profile');
          }
        },
      ),
    );
  }
}

class _ActionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  const _ActionCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, size: 22, color: color),
              ),
              const SizedBox(height: 8),
              Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13.5),
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

