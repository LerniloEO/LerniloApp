import 'dart:math';

T getRandomElement<T>(List<T> list, {int? seed}) {
  return list[Random(seed).nextInt(list.length)];
}
