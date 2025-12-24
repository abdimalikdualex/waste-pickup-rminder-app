import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../controllers/reminder_controller.dart';
import '../../models/reminder.dart';
import '../../utils/date_utils.dart';

class EditReminderScreen extends StatefulWidget {
  final int? reminderId;
  const EditReminderScreen({super.key, this.reminderId});

  @override
  State<EditReminderScreen> createState() => _EditReminderScreenState();
}

class _EditReminderScreenState extends State<EditReminderScreen> {
  final _formKey = GlobalKey<FormState>();
  final _title = TextEditingController();
  final _notes = TextEditingController();
  DateTime _picked = DateTime.now();
  String _wasteType = 'General';
  Reminder? _reminder;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _load());
  }

  void _load() {
    final ctrl = Provider.of<ReminderController>(context, listen: false);
    if (widget.reminderId != null) {
      _reminder = ctrl.reminders.firstWhere((r) => r.id == widget.reminderId);
      _title.text = _reminder!.title;
      _notes.text = _reminder!.notes;
      _picked = _reminder!.scheduledAt;
      _wasteType = _reminder!.wasteType;
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    final ctrl = Provider.of<ReminderController>(context, listen: false);

    return Scaffold(
      appBar: AppBar(title: const Text('Edit Reminder')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(controller: _title, decoration: const InputDecoration(labelText: 'Title'), validator: (v) => (v == null || v.isEmpty) ? 'Required' : null),
              const SizedBox(height: 8),
              TextFormField(controller: _notes, decoration: const InputDecoration(labelText: 'Notes'), maxLines: 3),
              const SizedBox(height: 12),
              ListTile(title: Text('Scheduled: ${DateUtils.formatDate(_picked)}'), trailing: TextButton(child: const Text('Pick'), onPressed: () async {
                final d = await showDatePicker(context: context, initialDate: _picked, firstDate: DateTime.now(), lastDate: DateTime.now().add(const Duration(days: 365)));
                if (d != null) setState(() => _picked = d);
              })),
              const SizedBox(height: 16),
              ElevatedButton(onPressed: () async {
                if (_reminder == null) return;
                if (!_formKey.currentState!.validate()) return;
                _reminder = Reminder(id: _reminder!.id, title: _title.text.trim(), notes: _notes.text.trim(), scheduledAt: _picked, wasteType: _wasteType, done: _reminder!.done);
                await ctrl.update(_reminder!);
                Navigator.pop(context);
              }, child: const Text('Update'))
            ],
          ),
        ),
      ),
    );
  }
}
