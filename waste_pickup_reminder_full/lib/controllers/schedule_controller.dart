import 'package:flutter/material.dart';
import '../services/waste_schedule_service.dart';

class ScheduleController extends ChangeNotifier {
  final WasteScheduleService _svc = WasteScheduleService();
  Map<String, dynamic>? schedule;
  bool loading = false;

  Future<void> load(String area) async {
    loading = true;
    notifyListeners();
    schedule = await _svc.getScheduleForArea(area);
    loading = false;
    notifyListeners();
  }
}
