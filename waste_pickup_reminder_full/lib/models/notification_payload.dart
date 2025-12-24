class NotificationPayload {
  final int id;
  final String title;
  final String body;
  NotificationPayload({required this.id, required this.title, required this.body});

  Map<String, dynamic> toMap() => {'id': id, 'title': title, 'body': body};
}
