import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/responsive_container.dart';
import '../data/auth_repository.dart';
import '../data/registration_repository.dart';
import '../domain/program_registration.dart';
import 'widgets/schedule_slot_picker.dart';

class CourseRegistrationScreen extends ConsumerStatefulWidget {
  final List<Course>? initialCourses;
  final ProgramRegistration? initialRegistration;

  const CourseRegistrationScreen({
    super.key,
    this.initialCourses,
    this.initialRegistration,
  });

  @override
  ConsumerState<CourseRegistrationScreen> createState() =>
      _CourseRegistrationScreenState();
}

class _CourseRegistrationScreenState
    extends ConsumerState<CourseRegistrationScreen> {
  final _formKey = GlobalKey<FormState>();
  String? _selectedCourseId;
  String _role = 'mentee';
  final _gradeController = TextEditingController();
  final _notesController = TextEditingController();
  int _maxMentees = 5;
  final Set<int> _selectedSlots = {};
  bool _isSubmitting = false;
  String? _editingRegistrationId;
  RegistrationLockStatus _lockStatus = const RegistrationLockStatus();

  @override
  void initState() {
    super.initState();
    if (widget.initialRegistration != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _startEditing(widget.initialRegistration!);
      });
    }
  }

  Future<void> _startEditing(ProgramRegistration reg) async {
    setState(() {
      _editingRegistrationId = reg.id;
      _selectedCourseId = reg.courseId;
      _role = reg.role;
      _gradeController.text =
          reg.courseGrade != null ? reg.courseGrade.toString() : '';
      _notesController.text = reg.strengthsOrNeeds ?? '';
      _maxMentees = reg.maxMentees;
      _selectedSlots
        ..clear()
        ..addAll(reg.availableSlots);
      _lockStatus = const RegistrationLockStatus();
    });

    if (widget.initialCourses == null) {
      final profile = ref.read(currentProfileProvider).value;
      if (profile != null) {
        try {
          final status = await ref
              .read(registrationRepositoryProvider)
              .getRegistrationLockStatus(
                userId: profile.id,
                courseId: reg.courseId,
              );
          if (mounted && _editingRegistrationId == reg.id) {
            setState(() => _lockStatus = status);
          }
        } catch (_) {
          // Ignore lock check errors on offline/mocked environments
        }
      }
    }
  }

  void _cancelEditing() {
    setState(() {
      _editingRegistrationId = null;
      _selectedCourseId = null;
      _role = 'mentee';
      _gradeController.clear();
      _notesController.clear();
      _maxMentees = 5;
      _selectedSlots.clear();
      _lockStatus = const RegistrationLockStatus();
    });
  }

  @override
  void dispose() {
    _gradeController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    if (_selectedCourseId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Vui lòng chọn học phần')),
      );
      return;
    }

    final profile = ref.read(currentProfileProvider).value;
    if (profile == null) return;

    setState(() => _isSubmitting = true);
    try {
      await ref.read(registrationRepositoryProvider).upsertRegistration(
            userId: profile.id,
            courseId: _selectedCourseId!,
            role: _role,
            courseGrade: _role == 'mentor'
                ? double.tryParse(_gradeController.text)
                : null,
            strengthsOrNeeds: _notesController.text,
            maxMentees: _maxMentees,
            availableSlots: _selectedSlots.toList(),
          );
      ref.invalidate(myRegistrationsProvider);
      if (mounted) {
        final wasEditing = _editingRegistrationId != null;
        if (wasEditing) {
          _cancelEditing();
        }
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              wasEditing
                  ? 'Cập nhật đăng ký học phần thành công!'
                  : 'Lưu đăng ký học phần thành công!',
            ),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Lỗi đăng ký: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final coursesAsync = widget.initialCourses != null
        ? AsyncValue.data(widget.initialCourses!)
        : ref.watch(coursesProvider);
    final myRegsAsync = widget.initialCourses != null
        ? const AsyncValue<List<ProgramRegistration>>.data([])
        : ref.watch(myRegistrationsProvider);

    final formWidget = Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (_editingRegistrationId != null)
            Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: AppColors.coralLight,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppColors.coral.withValues(alpha: 0.3)),
              ),
              child: Row(
                children: [
                  const Icon(Icons.edit_note_rounded, color: AppColors.coral),
                  const SizedBox(width: 8),
                  const Expanded(
                    child: Text(
                      'Đang chỉnh sửa đăng ký học phần',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: AppColors.coral,
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: _cancelEditing,
                    child: const Text('Hủy'),
                  ),
                ],
              ),
            ),
          const Text(
            'Chọn học phần *',
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          coursesAsync.when(
            data: (courses) => GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 1.85,
              ),
              itemCount: courses.length,
              itemBuilder: (context, index) {
                final c = courses[index];
                final isSelected = c.id == _selectedCourseId;
                final tileColor =
                    AppColors.subjectPalette[index % AppColors.subjectPalette.length];
                final canTap = _editingRegistrationId == null;
                return InkWell(
                  borderRadius: BorderRadius.circular(18),
                  onTap: canTap
                      ? () => setState(() => _selectedCourseId = c.id)
                      : null,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? tileColor
                          : tileColor.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                        color: isSelected
                            ? AppColors.textDark
                            : tileColor.withValues(alpha: 0.35),
                        width: isSelected ? 2 : 1,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? Colors.white.withValues(alpha: 0.25)
                                    : tileColor.withValues(alpha: 0.2),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                c.code,
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w800,
                                  color: isSelected ? Colors.white : tileColor,
                                ),
                              ),
                            ),
                            if (isSelected)
                              const Icon(
                                Icons.check_circle_rounded,
                                color: Colors.white,
                                size: 18,
                              ),
                          ],
                        ),
                        Text(
                          c.name,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: isSelected ? Colors.white : AppColors.textDark,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
            loading: () => const LinearProgressIndicator(),
            error: (e, _) => Text('Lỗi tải học phần: $e'),
          ),
                  const SizedBox(height: 16),
                  SegmentedButton<String>(
                    segments: const [
                      ButtonSegment(value: 'mentee', label: Text('Mentee')),
                      ButtonSegment(value: 'mentor', label: Text('Mentor')),
                    ],
                    selected: {_role},
                    onSelectionChanged: (set) {
                      setState(() => _role = set.first);
                    },
                  ),
                  const SizedBox(height: 16),
                  if (_role == 'mentor') ...[
                    TextFormField(
                      controller: _gradeController,
                      keyboardType:
                          const TextInputType.numberWithOptions(decimal: true),
                      decoration: const InputDecoration(
                        labelText: 'Điểm tổng kết môn (thang 10) *',
                        border: OutlineInputBorder(),
                      ),
                      validator: (v) {
                        if (_role != 'mentor') return null;
                        final grade = double.tryParse(v ?? '');
                        if (grade == null || grade < 0 || grade > 10) {
                          return 'Nhập điểm hợp lệ (0 - 10)';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    DropdownButtonFormField<int>(
                      initialValue: _maxMentees,
                      decoration: const InputDecoration(
                        labelText: 'Số lượng Mentee tối đa',
                        border: OutlineInputBorder(),
                      ),
                      items: [1, 2, 3, 4, 5, 6, 8, 10]
                          .where((n) => n >= _lockStatus.activeMenteeCount)
                          .map((n) => DropdownMenuItem(
                                value: n,
                                child: Text('$n Mentee'),
                              ))
                          .toList(),
                      onChanged: (v) {
                        if (v != null) setState(() => _maxMentees = v);
                      },
                    ),
                    const SizedBox(height: 16),
                  ],
                  TextFormField(
                    controller: _notesController,
                    maxLines: 2,
                    decoration: InputDecoration(
                      labelText: _role == 'mentor'
                          ? 'Thế mạnh kiến thức'
                          : 'Chủ đề / Kiến thức đang gặp khó khăn',
                      border: const OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 16),
                  ScheduleSlotPicker(
                    selectedSlots: _selectedSlots,
                    onToggleSlot: (slot) {
                      setState(() {
                        if (_selectedSlots.contains(slot)) {
                          _selectedSlots.remove(slot);
                        } else {
                          _selectedSlots.add(slot);
                        }
                      });
                    },
                  ),
                  const SizedBox(height: 20),
                  FilledButton(
                    onPressed: _isSubmitting ? null : _submit,
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.coral,
                      foregroundColor: Colors.white,
                      shape: const StadiumBorder(),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
            child: _isSubmitting
                ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Text(
                    _editingRegistrationId != null
                        ? 'Cập nhật đăng ký'
                        : 'Lưu đăng ký',
                  ),
          ),
        ],
      ),
    );

    final registeredListWidget = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Học phần đã đăng ký',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 8),
        myRegsAsync.when(
          data: (regs) {
            if (regs.isEmpty) {
              return const Card(
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Text('Bạn chưa đăng ký học phần nào.'),
                ),
              );
            }
            return Column(
              children: regs.map((r) {
                final isBeingEdited = r.id == _editingRegistrationId;
                return Card(
                  color: isBeingEdited
                      ? Theme.of(context).colorScheme.primaryContainer.withValues(alpha: 0.4)
                      : null,
                  child: ListTile(
                    onTap: () => _startEditing(r),
                    title: Text(
                        '${r.courseCode ?? ''} - ${r.courseName ?? r.courseId}'),
                    subtitle: Text(
                      'Vai trò: ${r.role.toUpperCase()} • ${r.availableSlots.length} buổi rảnh',
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit_outlined),
                          tooltip: 'Chỉnh sửa',
                          onPressed: () => _startEditing(r),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete_outline, color: Colors.red),
                          tooltip: 'Xóa',
                          onPressed: () async {
                            final profile = ref.read(currentProfileProvider).value;
                            if (profile != null && widget.initialCourses == null) {
                              final status = await ref
                                  .read(registrationRepositoryProvider)
                                  .getRegistrationLockStatus(
                                    userId: profile.id,
                                    courseId: r.courseId,
                                  );
                              if (!status.canDelete) {
                                if (context.mounted) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text(
                                        'Không thể xóa đăng ký vì bạn đang tham gia phòng học hoạt động của học phần này.',
                                      ),
                                    ),
                                  );
                                }
                                return;
                              }
                            }
                            if (isBeingEdited) _cancelEditing();
                            await ref
                                .read(registrationRepositoryProvider)
                                .deleteRegistration(r.id);
                            ref.invalidate(myRegistrationsProvider);
                          },
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            );
          },
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => Text('Lỗi tải danh sách: $e'),
        ),
      ],
    );

    return Scaffold(
      backgroundColor: AppColors.creamBg,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        title: const Text('Đăng ký Mentor / Mentee'),
      ),
      body: SingleChildScrollView(
        child: ResponsiveContainer(
          maxWidth: 960,
          child: LayoutBuilder(
            builder: (context, constraints) {
              if (constraints.maxWidth >= 800) {
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 3, child: formWidget),
                    const SizedBox(width: 24),
                    Expanded(flex: 2, child: registeredListWidget),
                  ],
                );
              }
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  formWidget,
                  const SizedBox(height: 28),
                  registeredListWidget,
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

