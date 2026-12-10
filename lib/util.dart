import 'dart:math';

T? getRandomElement<T>(List<T> list, {int? seed}) {
  if (list.isEmpty) return null;
  return list[Random(seed).nextInt(list.length)];
}
