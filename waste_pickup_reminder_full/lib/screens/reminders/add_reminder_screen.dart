import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../controllers/reminder_controller.dart';
import '../../models/reminder.dart';
import '../../models/waste_type.dart';
import '../../utils/date_utils.dart';

class AddReminderScreen extends StatefulWidget {
  const AddReminderScreen({super.key});

  @override
  State<AddReminderScreen> createState() => _AddReminderScreenState();
}

class _AddReminderScreenState extends State<AddReminderScreen> {
  final _formKey = GlobalKey<FormState>();
  final _title = TextEditingController();
  final _notes = TextEditingController();
  DateTime _picked = DateTime.now().add(const Duration(days: 1));
  String _wasteType = 'General';

  @override
  Widget build(BuildContext context) {
    final ctrl = Provider.of<ReminderController>(context, listen: false);

    return Scaffold(
      appBar: AppBar(title: const Text('Add Reminder')),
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
              DropdownButtonFormField<String>(
                value: _wasteType,
                items: WasteType.sample().map((w) => DropdownMenuItem(value: w.name, child: Text(w.name))).toList(),
                onChanged: (v) => setState(() => _wasteType = v ?? 'General'),
                decoration: const InputDecoration(labelText: 'Waste Type'),
              ),
              const SizedBox(height: 12),
              ListTile(
                title: Text('Scheduled: ${DateUtils.formatDate(_picked)}'),
                trailing: TextButton(child: const Text('Pick'), onPressed: () async {
                  final d = await showDatePicker(context: context, initialDate: _picked, firstDate: DateTime.now(), lastDate: DateTime.now().add(const Duration(days: 365)));
                  if (d != null) setState(() => _picked = d);
                }),
              ),
              const SizedBox(height: 16),
              ElevatedButton(onPressed: () async {
                if (!_formKey.currentState!.validate()) return;
                final r = Reminder(title: _title.text.trim(), notes: _notes.text.trim(), scheduledAt: _picked, wasteType: _wasteType);
                await ctrl.add(r);
                Navigator.pop(context);
              }, child: const Text('Save'))
            ],
          ),
        ),
      ),
    );
  }
}
