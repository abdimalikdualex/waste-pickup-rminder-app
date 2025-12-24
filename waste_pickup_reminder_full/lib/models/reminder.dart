class Reminder {
  int? id;
  String title;
  String notes;
  DateTime scheduledAt;
  String wasteType;
  bool done;

  Reminder({
    this.id,
    required this.title,
    required this.notes,
    required this.scheduledAt,
    this.wasteType = 'General',
    this.done = false,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'notes': notes,
      'scheduledAt': scheduledAt.toIso8601String(),
      'wasteType': wasteType,
      'done': done ? 1 : 0,
    };
  }

  factory Reminder.fromMap(Map<String, dynamic> m) {
    return Reminder(
      id: m['id'] as int?,
      title: m['title'] as String? ?? '',
      notes: m['notes'] as String? ?? '',
      scheduledAt: DateTime.parse(m['scheduledAt'] as String),
      wasteType: m['wasteType'] as String? ?? 'General',
      done: (m['done'] as int) == 1,
    );
  }
}
