class AppNotification {
  final String name;
  final String message;
  final String time;
  final bool isRead;

  const AppNotification({
    required this.name,
    required this.message,
    required this.time,
    this.isRead = false,
  });
}