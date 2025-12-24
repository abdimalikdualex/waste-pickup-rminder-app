class Validators {
  static String? required(String? v) => (v == null || v.isEmpty) ? 'Required' : null;
}
