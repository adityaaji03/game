import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import 'package:flame/collisions.dart';
import 'package:flame/events.dart';

class Basket extends PositionComponent
    with HasGameRef, CollisionCallbacks, DragCallbacks {
  Basket() : super(size: Vector2(80, 60));

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    position = Vector2(200, 600);
    anchor = Anchor.center;
    add(RectangleHitbox());
  }
  @override
  void onDragUpdate(DragUpdateEvent event) {
    position.x += event.localDelta.x;

    // Biar nggak keluar layar
    position.x = position.x.clamp(size.x / 2, gameRef.size.x - size.x / 2);
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);

    final paint = Paint()
      ..color = Colors.brown
      ..style = PaintingStyle.fill;

    canvas.drawRect(Rect.fromLTWH(0, 0, size.x, size.y), paint);
  }
}
