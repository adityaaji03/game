import 'dart:math';
import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import 'package:flame/collisions.dart';
import '../fruit_catcher_game.dart';
import 'basket.dart';
import 'package:flame_audio/flame_audio.dart';

class Fruit extends PositionComponent
    with HasGameRef<FruitCatcherGame>, CollisionCallbacks {
  final double fallSpeed = 200;
  final Random random = Random();

  Fruit({super.position}) : super(size: Vector2.all(40));

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    anchor = Anchor.center;
    add(CircleHitbox());
  }
  @override
  void onCollision(Set<Vector2> intersectionPoints, PositionComponent other) {
    super.onCollision(intersectionPoints, other);

    if (other is Basket) {
       FlameAudio.play('sfx.wav'); 
      gameRef.incrementScore();
      removeFromParent();
    }
  }

  @override
  void update(double dt) {
    super.update(dt);

    // Gerak ke bawah
    position.y += fallSpeed * dt;

    // Hapus kalau sudah lewat bawah layar
    if (position.y > 1000) {
      removeFromParent();
    }
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);

    final paint = Paint()
      ..color = Colors.red
      ..style = PaintingStyle.fill;

    canvas.drawCircle(Offset(size.x / 2, size.y / 2), size.x / 2, paint);
  }
}
