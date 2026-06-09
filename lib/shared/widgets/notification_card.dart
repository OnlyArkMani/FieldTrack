import '../models/employee_model.dart';
import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_typography.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/theme/app_theme.dart';
import '../../features/notification/models/notification_models.dart';

// ─── NotificationCard ─────────────────────────────────────────────────────────

/// A list-item card representing a single [AlertModel] notification.
///
/// Features:
/// - Left-border accent colour driven by read / action-required state.
/// - Tinted icon badge matching the [AlertType] semantic colour.
/// - Unread background tint (light indigo / dark indigo-overlay).
/// - Optional "Tap to review" prompt for alerts that [AlertModel.requiresAction].
///
/// **Usage:**
/// ```dart
/// NotificationCard(
///   alert: alert,
///   onTap: () => context.push('/alerts/${alert.id}'),
///   onDismiss: () => ref.read(alertsProvider.notifier).dismiss(alert.id),
/// )
/// ```
class NotificationCard extends StatelessWidget {
  /// The notification data model to render.
  final NotificationResponse alert;

  /// Called when the user taps the card.
  final VoidCallback? onTap;

  /// Called when the user dismisses this card (e.g. via swipe or button).
  final VoidCallback? onDismiss;

  const NotificationCard({
    super.key,
    required this.alert,
    this.onTap,
    this.onDismiss,
  });

  // ── Icon resolution ─────────────────────────────────────────────

  IconData get _icon {
    switch (alert.type) {
      case 'GEOFENCE_ENTRY':
        return Icons.location_on_rounded;
      case 'GEOFENCE_EXIT':
      case 'COMPLIANCE_VIOLATION':
        return Icons.shield_rounded;
      case 'ATTENDANCE_REMINDER':
        return Icons.check_circle_rounded;
      case 'LOW_BATTERY':
        return Icons.battery_alert_rounded;
      case 'GPS_DISABLED':
        return Icons.gps_off_rounded;
      case 'SITE_ASSIGNMENT':
        return Icons.task_alt_rounded;
      case 'TEAM_ANNOUNCEMENT':
      default:
        return Icons.notifications_rounded;
    }
  }

  // ── Semantic colours ────────────────────────────────────────────

  Color get _iconColor {
    switch (alert.type) {
      case 'GEOFENCE_ENTRY':
        return AppColors.success500;
      case 'COMPLIANCE_VIOLATION':
      case 'GEOFENCE_EXIT':
        return AppColors.dangerRose;
      case 'ATTENDANCE_REMINDER':
        return AppColors.primary600;
      case 'LOW_BATTERY':
        return AppColors.warning500;
      case 'GPS_DISABLED':
        return AppColors.violet500;
      case 'SITE_ASSIGNMENT':
        return AppColors.success500;
      case 'TEAM_ANNOUNCEMENT':
      default:
        return AppColors.gray500;
    }
  }

  /// Left-border accent colour.
  /// - Critical / action-required → rose red.
  /// - Unread → primary indigo.
  /// - Read → transparent (no border).
  Color get _leftBorderColor {
    if (!alert.isRead) return AppColors.primary600;
    return Colors.transparent;
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final backgroundColor = !alert.isRead
        ? (isDark
            ? AppColors.primary900.withValues(alpha: 0.28)
            : AppColors.primary50)
        : (isDark ? AppColors.darkSurface : AppColors.white);

    final borderColor = isDark ? AppColors.darkBorder : AppColors.gray200;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
          border: Border(
            left: BorderSide(color: _leftBorderColor, width: 3),
            top: BorderSide(color: isDark ? AppColors.darkBorder : AppColors.white.withValues(alpha: 0.5)),
            right: BorderSide(color: isDark ? AppColors.darkBorder : AppColors.white.withValues(alpha: 0.5)),
            bottom: BorderSide(color: isDark ? AppColors.darkBorder : AppColors.white.withValues(alpha: 0.5)),
          ),
          boxShadow: AppTheme.shadowMedium,
        ),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.s4),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Icon badge ──────────────────────────────────────
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: _iconColor.withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                ),
                child: Icon(_icon, size: 18, color: _iconColor),
              ),

              const SizedBox(width: AppSpacing.s3),

              // ── Text content ────────────────────────────────────
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title + timestamp row
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            alert.title,
                            style: AppTypography.bodyMedium(
                              color: isDark
                                  ? AppColors.gray100
                                  : AppColors.gray900,
                            ),
                          ),
                        ),
                        const SizedBox(width: AppSpacing.s2),
                        Text(
                          alert.createdAt.substring(11, 16),
                          style: AppTypography.caption(
                            color: isDark
                                ? AppColors.gray400
                                : AppColors.gray500,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 4),

                    // Body text
                    Text(
                      alert.body,
                      style: AppTypography.bodySm(
                        color:
                            isDark ? AppColors.gray400 : AppColors.gray600,
                      ),
                    ),

                    // Action prompt removed as it's not in NotificationResponse
                  ],
                ),
              ),

              // ── Dismiss button ──────────────────────────────────
              if (onDismiss != null) ...[
                const SizedBox(width: AppSpacing.s2),
                GestureDetector(
                  onTap: onDismiss,
                  child: Icon(
                    Icons.close_rounded,
                    size: 16,
                    color: isDark ? AppColors.gray500 : AppColors.gray400,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

// ─── AppToast ─────────────────────────────────────────────────────────────────

/// An overlay toast notification used for ephemeral feedback.
///
/// Designed to be shown via an overlay entry, snack-bar replacement, or a
/// package such as `overlay_support`.  The widget itself is purely presentational
/// — lifecycle / auto-dismiss logic is managed by the caller.
///
/// **Usage:**
/// ```dart
/// AppToast(
///   title: 'Check-in recorded',
///   body: 'Alice marked present at 09:03 AM.',
///   type: AlertType.checkIn,
///   actionLabel: 'View',
///   onAction: () => context.push('/employees/alice'),
///   onDismiss: overlayEntry.remove,
/// )
/// ```
class AppToast extends StatelessWidget {
  /// Primary headline text shown in the toast.
  final String title;

  /// Optional secondary body text below the title.
  final String? body;

  /// Alert type controlling the leading icon and its colour.
  final AlertType type;

  /// Called when the user taps the dismiss (×) button.
  final VoidCallback? onDismiss;

  /// Called when the user taps the optional action button.
  final VoidCallback? onAction;

  /// Label for the optional action button. Requires [onAction] to be non-null.
  final String? actionLabel;

  const AppToast({
    super.key,
    required this.title,
    this.body,
    required this.type,
    this.onDismiss,
    this.onAction,
    this.actionLabel,
  });

  // ── Icon resolution ─────────────────────────────────────────────

  IconData get _icon {
    switch (type) {
      case AlertType.geofenceEntry:
        return Icons.location_on_rounded;
      case AlertType.geofenceBreach:
        return Icons.shield_rounded;
      case AlertType.checkIn:
        return Icons.check_circle_rounded;
      case AlertType.noCheckIn:
        return Icons.cancel_rounded;
      case AlertType.lowBattery:
        return Icons.battery_alert_rounded;
      case AlertType.gpsOff:
        return Icons.gps_off_rounded;
      case AlertType.taskComplete:
        return Icons.task_alt_rounded;
      case AlertType.manualRequest:
        return Icons.edit_note_rounded;
      case AlertType.system:
        return Icons.notifications_rounded;
    }
  }

  Color get _iconColor {
    switch (type) {
      case AlertType.geofenceEntry:
        return AppColors.success500;
      case AlertType.geofenceBreach:
        return AppColors.dangerRose;
      case AlertType.checkIn:
        return AppColors.primary600;
      case AlertType.noCheckIn:
        return AppColors.warning500;
      case AlertType.lowBattery:
        return AppColors.warning500;
      case AlertType.gpsOff:
        return AppColors.violet500;
      case AlertType.taskComplete:
        return AppColors.success500;
      case AlertType.manualRequest:
        return AppColors.info500;
      case AlertType.system:
        return AppColors.gray500;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: AppSpacing.s4,
        vertical: AppSpacing.s2,
      ),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkElevated : AppColors.white,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
        border: Border.all(
          color: isDark ? AppColors.darkBorder : AppColors.white.withValues(alpha: 0.5),
          width: 1.5,
        ),
        boxShadow: AppTheme.shadowOverlay,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.s4,
          vertical: AppSpacing.s3,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Icon badge ────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.only(top: 1),
              child: Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: _iconColor.withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                ),
                child: Icon(_icon, size: 16, color: _iconColor),
              ),
            ),

            const SizedBox(width: AppSpacing.s3),

            // ── Text content ──────────────────────────────────────
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    title,
                    style: AppTypography.bodyMedium(
                      color: isDark ? AppColors.gray100 : AppColors.gray900,
                    ),
                  ),
                  if (body != null) ...[
                    const SizedBox(height: 2),
                    Text(
                      body!,
                      style: AppTypography.bodySm(
                        color:
                            isDark ? AppColors.gray400 : AppColors.gray600,
                      ),
                    ),
                  ],
                  if (actionLabel != null && onAction != null) ...[
                    const SizedBox(height: AppSpacing.s2),
                    GestureDetector(
                      onTap: onAction,
                      child: Text(
                        actionLabel!,
                        style: AppTypography.caption(
                            color: AppColors.primary600),
                      ),
                    ),
                  ],
                ],
              ),
            ),

            // ── Dismiss button ────────────────────────────────────
            if (onDismiss != null) ...[
              const SizedBox(width: AppSpacing.s2),
              GestureDetector(
                onTap: onDismiss,
                child: Icon(
                  Icons.close_rounded,
                  size: 16,
                  color: isDark ? AppColors.gray500 : AppColors.gray400,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
