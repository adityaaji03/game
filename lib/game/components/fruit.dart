import 'dart:math';
import 'package:flame/components.dart';
import 'package:flutter/material.dart';

class Fruit extends PositionComponent {
  final double fallSpeed = 200;
  final Random random = Random();

  Fruit({super.position}) : super(size: Vector2.all(40));

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    anchor = Anchor.center;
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
