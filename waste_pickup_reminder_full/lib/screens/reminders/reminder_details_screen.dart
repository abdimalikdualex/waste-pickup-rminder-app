import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../controllers/reminder_controller.dart';

class ReminderDetailsScreen extends StatelessWidget {
  final int? reminderId;
  const ReminderDetailsScreen({super.key, this.reminderId});

  @override
  Widget build(BuildContext context) {
    final ctrl = Provider.of<ReminderController>(context);
    final r = ctrl.reminders.firstWhere((e) => e.id == reminderId);

    return Scaffold(
      appBar: AppBar(title: Text(r.title)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Type: ${r.wasteType}'),
          const SizedBox(height: 8),
          Text('Scheduled: ${r.scheduledAt.toLocal()}'),
          const SizedBox(height: 12),
          Text('Notes:'),
          const SizedBox(height: 4),
          Text(r.notes),
        ]),
      ),
    );
  }
}
