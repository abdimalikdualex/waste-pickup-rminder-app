class ApiService {
  // Stub for remote calls to municipality schedules, etc.
  Future<String> fetchScheduleFor(String region) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return 'Mon,Thu'; // example pattern
  }
}
