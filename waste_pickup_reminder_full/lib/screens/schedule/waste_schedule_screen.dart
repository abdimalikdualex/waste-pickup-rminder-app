import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../controllers/schedule_controller.dart';

class WasteScheduleScreen extends StatelessWidget {
  const WasteScheduleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Provider.of<ScheduleController>(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Waste Schedule')),
      body: ctrl.loading ? const Center(child: CircularProgressIndicator()) : ctrl.schedule == null ? const Center(child: Text('No schedule loaded')) : ListView(children: [
        ListTile(title: Text('Area: ${ctrl.schedule!['area']}')),
        ...((ctrl.schedule!['days'] as List).map((d) => ListTile(title: Text(d))))
      ]),
    );
  }
}
