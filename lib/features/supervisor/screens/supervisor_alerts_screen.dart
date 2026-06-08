import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_typography.dart';
import '../../../core/constants/app_spacing.dart';
import '../../notification/providers/notification_provider.dart';
import '../../../shared/widgets/notification_card.dart';

class SupervisorAlertsScreen extends ConsumerWidget {
  const SupervisorAlertsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBg : AppColors.gray50,
      appBar: AppBar(
        title: const Text('Alerts'),
        actions: [
          TextButton(
            onPressed: () => ref.read(notificationsProvider.notifier).markAllAsRead(),
            child: Text('Mark all read', style: AppTypography.bodySm(color: AppColors.primary600)),
          ),
        ],
      ),
      body: ref.watch(notificationsProvider).when(
        data: (alerts) {
          if (alerts.isEmpty) {
            return const Center(child: Text('No notifications'));
          }
          return ListView.builder(
            padding: const EdgeInsets.all(AppSpacing.s4),
            itemCount: alerts.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.s3),
                child: NotificationCard(
                  alert: alerts[index],
                  onTap: () {
                    if (!alerts[index].isRead) {
                      ref.read(notificationsProvider.notifier).markAsRead(alerts[index].id);
                    }
                  },
                ).animate(delay: Duration(milliseconds: index * 60))
                 .fadeIn(duration: 300.ms)
                 .slideY(begin: 0.1, end: 0),
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, st) => Center(child: Text('Error loading notifications: $e')),
      ),
    );
  }
}
