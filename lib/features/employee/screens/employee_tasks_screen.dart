import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_typography.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/theme/app_theme.dart';

import '../../../shared/models/employee_model.dart';
import '../../../shared/widgets/status_chip.dart';

class EmployeeTasksScreen extends ConsumerStatefulWidget {
  const EmployeeTasksScreen({super.key});

  @override
  ConsumerState<EmployeeTasksScreen> createState() => _EmployeeTasksScreenState();
}

class _EmployeeTasksScreenState extends ConsumerState<EmployeeTasksScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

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
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBg : AppColors.gray50,
      appBar: AppBar(
        title: const Text('My Tasks'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'All'),
            Tab(text: 'Pending'),
            Tab(text: 'In Progress'),
            Tab(text: 'Done'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _TaskList(tasks: <TaskModel>[], isDark: isDark),
          _TaskList(
            tasks: <TaskModel>[]
                .where((t) => t.status == TaskStatus.pending)
                .toList(),
            isDark: isDark,
          ),
          _TaskList(
            tasks: <TaskModel>[]
                .where((t) => t.status == TaskStatus.inProgress)
                .toList(),
            isDark: isDark,
          ),
          _TaskList(
            tasks: <TaskModel>[]
                .where((t) => t.status == TaskStatus.completed)
                .toList(),
            isDark: isDark,
          ),
        ],
      ),
    );
  }
}

// ── Task List ──────────────────────────────────────────────────────────────

class _TaskList extends ConsumerWidget {
  final List<TaskModel> tasks;
  final bool isDark;

  const _TaskList({required this.tasks, required this.isDark});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (tasks.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.task_alt_rounded,
              size: 64,
              color: isDark ? AppColors.gray600 : AppColors.gray300,
            ),
            const SizedBox(height: AppSpacing.s4),
            Text(
              'No tasks here',
              style: AppTypography.headingLg(
                color: isDark ? AppColors.gray400 : AppColors.gray500,
              ),
            ),
            const SizedBox(height: AppSpacing.s2),
            Text(
              'All clear!',
              style: AppTypography.body(
                color: isDark ? AppColors.gray500 : AppColors.gray400,
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(AppSpacing.s4),
      itemCount: tasks.length,
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.s3),
          child: _TaskCard(task: tasks[index], isDark: isDark)
              .animate(delay: Duration(milliseconds: index * 60))
              .fadeIn(duration: 300.ms)
              .slideY(begin: 0.1, end: 0),
        );
      },
    );
  }
}

// ── Task Card ──────────────────────────────────────────────────────────────

class _TaskCard extends ConsumerWidget {
  final TaskModel task;
  final bool isDark;

  const _TaskCard({required this.task, required this.isDark});

  Color get _statusColor {
    switch (task.status) {
      case TaskStatus.pending:
        return AppColors.warning500;
      case TaskStatus.inProgress:
        return AppColors.info500;
      case TaskStatus.completed:
        return AppColors.success500;
      case TaskStatus.overdue:
        return AppColors.dangerRose;
    }
  }

  IconData get _statusIcon {
    switch (task.status) {
      case TaskStatus.pending:
        return Icons.radio_button_unchecked;
      case TaskStatus.inProgress:
        return Icons.pending_rounded;
      case TaskStatus.completed:
        return Icons.check_circle_rounded;
      case TaskStatus.overdue:
        return Icons.warning_rounded;
    }
  }

  double get _progressValue {
    switch (task.status) {
      case TaskStatus.completed:
        return 1.0;
      case TaskStatus.inProgress:
        return 0.5;
      case TaskStatus.pending:
      case TaskStatus.overdue:
        return 0.0;
    }
  }

  String get _actionLabel {
    switch (task.status) {
      case TaskStatus.inProgress:
        return 'Mark Complete';
      default:
        return 'Start Task';
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : AppColors.white,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
        border: Border(
          left: BorderSide(color: _statusColor, width: 4),
          top: BorderSide(
            color: isDark ? AppColors.darkBorder : AppColors.white.withValues(alpha: 0.5),
            width: 1.5,
          ),
          right: BorderSide(
            color: isDark ? AppColors.darkBorder : AppColors.white.withValues(alpha: 0.5),
            width: 1.5,
          ),
          bottom: BorderSide(
            color: isDark ? AppColors.darkBorder : AppColors.white.withValues(alpha: 0.5),
            width: 1.5,
          ),
        ),
        boxShadow: AppTheme.shadowLow,
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.s4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Title row ─────────────────────────────────────────
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 2),
                  child: Icon(_statusIcon, color: _statusColor, size: 18),
                ),
                const SizedBox(width: AppSpacing.s2),
                Expanded(
                  child: Text(
                    task.title,
                    style: AppTypography.heading(
                      color: isDark ? AppColors.gray100 : AppColors.gray900,
                    ),
                  ),
                ),
                const SizedBox(width: AppSpacing.s2),
                PriorityChip(priority: task.priority),
              ],
            ),
            const SizedBox(height: AppSpacing.s2),

            // ── Meta row: site + due time ──────────────────────────
            Row(
              children: [
                Icon(
                  Icons.location_on_rounded,
                  size: 14,
                  color: isDark ? AppColors.gray400 : AppColors.gray500,
                ),
                const SizedBox(width: 4),
                Text(
                  task.site,
                  style: AppTypography.bodySm(
                    color: isDark ? AppColors.gray400 : AppColors.gray600,
                  ),
                ),
                const SizedBox(width: AppSpacing.s3),
                Icon(
                  Icons.access_time_rounded,
                  size: 14,
                  color: isDark ? AppColors.gray400 : AppColors.gray500,
                ),
                const SizedBox(width: 4),
                Text(
                  'Due ${task.dueTime}',
                  style: AppTypography.bodySm(
                    color: isDark ? AppColors.gray400 : AppColors.gray600,
                  ),
                ),
              ],
            ),

            // ── Checklist progress ────────────────────────────────
            if (task.checklist.isNotEmpty) ...[
              const SizedBox(height: AppSpacing.s3),
              LinearProgressIndicator(
                value: _progressValue,
                backgroundColor:
                    isDark ? AppColors.darkBorderStrong : AppColors.gray200,
                valueColor: AlwaysStoppedAnimation<Color>(_statusColor),
                borderRadius: BorderRadius.circular(4),
                minHeight: 6,
              ),
              const SizedBox(height: AppSpacing.s1),
              Text(
                '${task.checklist.length} checklist item${task.checklist.length == 1 ? '' : 's'}',
                style: AppTypography.caption(
                  color: isDark ? AppColors.gray500 : AppColors.gray400,
                ),
              ),
            ],

            // ── Action button (hidden when done) ──────────────────
            if (task.status != TaskStatus.completed) ...[
              const SizedBox(height: AppSpacing.s3),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _statusColor,
                    foregroundColor: AppColors.white,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(AppSpacing.radiusFull),
                    ),
                  ),
                  child: Text(
                    _actionLabel,
                    style: AppTypography.label(color: AppColors.white),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
