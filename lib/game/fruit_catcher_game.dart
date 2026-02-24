import 'dart:math';
import 'package:flame/game.dart';
import 'package:flame/components.dart';
import 'package:flutter/material.dart';

import 'components/basket.dart';
import 'components/fruit.dart';

class FruitCatcherGame extends FlameGame with HasCollisionDetection {
  final ValueNotifier<int> scoreNotifier = ValueNotifier<int>(0);

  @override
  Color backgroundColor() => const Color(0xFF87CEEB);

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    // Tambah basket
    add(Basket());

    // Spawn buah tiap 1 detik (REKOMENDASI STABIL)
    add(TimerComponent(period: 1, repeat: true, onTick: spawnFruit));
  }

  void spawnFruit() {
    final random = Random();

    add(Fruit(position: Vector2(random.nextDouble() * size.x, -50)));
  }

  void incrementScore() {
    scoreNotifier.value++;
  }
}
