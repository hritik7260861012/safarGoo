enum NotificationType { booking, payment, owner, partner, admin }

/// Demonstration notification data. Nothing is fetched from FCM in Phase 1.
class NotificationItem {
  const NotificationItem({
    required this.id,
    required this.type,
    required this.titleKey,
    required this.bodyKey,
    required this.timeKey,
    this.read = false,
  });

  final String id;
  final NotificationType type;
  final String titleKey;
  final String bodyKey;
  final String timeKey;
  final bool read;

  NotificationItem copyWith({bool? read}) => NotificationItem(
        id: id,
        type: type,
        titleKey: titleKey,
        bodyKey: bodyKey,
        timeKey: timeKey,
        read: read ?? this.read,
      );
}
