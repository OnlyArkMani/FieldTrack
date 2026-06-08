import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'notification_repository.dart';
import '../models/notification_models.dart';

final notificationsProvider = StateNotifierProvider<NotificationsNotifier, AsyncValue<List<NotificationResponse>>>((ref) {
  return NotificationsNotifier(ref.watch(notificationRepositoryProvider));
});

class NotificationsNotifier extends StateNotifier<AsyncValue<List<NotificationResponse>>> {
  final NotificationRepository _repository;

  NotificationsNotifier(this._repository) : super(const AsyncValue.loading()) {
    fetchNotifications();
  }

  Future<void> fetchNotifications() async {
    state = const AsyncValue.loading();
    try {
      final response = await _repository.getNotifications();
      if (response.success && response.data != null) {
        state = AsyncValue.data(response.data!.content);
      } else {
        state = const AsyncValue.data<dynamic>[];
      }
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> markAsRead(String id) async {
    try {
      final response = await _repository.markAsRead(id);
      if (response.success && response.data != null) {
        // Update local state
        state = state.whenData((notifications) {
          return notifications.map((n) => n.id == id ? response.data! : n).toList();
        });
      }
    } catch (e) {
      // Log or handle error
    }
  }

  Future<void> markAllAsRead() async {
    final currentState = state.value;
    if (currentState == null) return;
    
    // Simplistic approach: call API for each unread (In real app, backend should have a bulk endpoint)
    for (var n in currentState.where((n) => !n.isRead)) {
      await markAsRead(n.id);
    }
  }
}
