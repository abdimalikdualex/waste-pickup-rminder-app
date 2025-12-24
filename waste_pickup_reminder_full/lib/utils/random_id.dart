import 'dart:math';

String randomId([int length = 8]) {
  const chars = 'abcdefghijklmnopqrstuvwxyz0123456789';
  final r = Random();
  return List.generate(length, (_) => chars[r.nextInt(chars.length)]).join();
}
