import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../controllers/reminder_controller.dart';
import '../../widgets/reminder_tile.dart';
import '../../config/routes.dart';
import '../home/dashboard_widget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Provider.of<ReminderController>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Waste Pickup')),
      body: ctrl.loading
          ? const Center(child: CircularProgressIndicator())
          : ctrl.reminders.isEmpty
              ? const Center(child: Text('No reminders yet.'))
              : ListView.builder(
                  itemCount: ctrl.reminders.length + 1,
                  itemBuilder: (context, i) {
                    if (i == 0) return const DashboardWidget();
                    final r = ctrl.reminders[i - 1];
                    return ReminderTile(reminder: r);
                  },
                ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.pushNamed(context, Routes.addReminder),
        child: const Icon(Icons.add),
      ),
    );
  }
}
