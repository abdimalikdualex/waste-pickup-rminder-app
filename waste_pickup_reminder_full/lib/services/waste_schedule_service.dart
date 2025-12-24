class WasteScheduleService {
  Future<Map<String, dynamic>> getScheduleForArea(String area) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return {'area': area, 'days': ['Monday', 'Thursday']};
  }
}
