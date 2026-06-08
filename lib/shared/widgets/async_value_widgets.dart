import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';

class LoadingStateWidget extends StatelessWidget {
  const LoadingStateWidget({super.key});
  @override
  Widget build(BuildContext context) {
    return const Center(child: CircularProgressIndicator());
  }
}

class ErrorStateWidget extends StatelessWidget {
  final Object error;
  final VoidCallback? onRetry;
  const ErrorStateWidget(this.error, {super.key, this.onRetry});
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.error_outline, color: AppColors.danger500, size: 48),
          const SizedBox(height: AppSpacing.s3),
          Text('Error: $error', textAlign: TextAlign.center),
          if (onRetry != null) ...[
            const SizedBox(height: AppSpacing.s3),
            ElevatedButton(onPressed: onRetry, child: const Text('Retry')),
          ],
        ],
      ),
    );
  }
}

class EmptyStateWidget extends StatelessWidget {
  final String message;
  const EmptyStateWidget({super.key, this.message = 'No data available'});
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.inbox, color: AppColors.gray400, size: 48),
          const SizedBox(height: AppSpacing.s3),
          Text(message, style: const TextStyle(color: AppColors.gray500)),
        ],
      ),
    );
  }
}
