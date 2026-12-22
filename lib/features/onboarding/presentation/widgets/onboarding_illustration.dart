import 'package:flutter/material.dart';

class OnboardingIllustration extends CustomPainter {
  const OnboardingIllustration({required this.index});

  final int index;

  static const _ink = Color(0xFF214D3A);
  static const _paper = Color(0xFFFFFCF4);
  static const _mint = Color(0xFFBCE5BF);
  static const _orange = Color(0xFFE7A366);
  static const _panelColors = [
    Color(0xFFDFEBDD),
    Color(0xFFF4E7CC),
    Color(0xFFDCEBE7),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawColor(_panelColors[index], BlendMode.src);
    final scale = size.shortestSide / 300;
    canvas.translate(size.width / 2, size.height / 2);
    canvas.scale(scale);
    canvas.translate(-150, -150);

    canvas.drawCircle(
      const Offset(150, 149),
      99,
      Paint()..color = _paper.withValues(alpha: .54),
    );
    canvas.drawCircle(
      const Offset(150, 149),
      116,
      Paint()
        ..color = _ink.withValues(alpha: .13)
        ..style = PaintingStyle.stroke,
    );

    final dots = Paint()..color = _ink.withValues(alpha: .23);
    for (var row = 0; row < 4; row++) {
      for (var column = 0; column < 4; column++) {
        canvas.drawCircle(Offset(27 + column * 7, 41 + row * 7), 1.25, dots);
        canvas.drawCircle(Offset(252 + column * 7, 242 + row * 7), 1.25, dots);
      }
    }
    _sparkle(canvas, const Offset(252, 73), 11);
    _sparkle(canvas, const Offset(44, 228), 7);

    switch (index) {
      case 0:
        _profile(canvas);
      case 1:
        _scanner(canvas);
      case 2:
        _directory(canvas);
    }
  }

  void _profile(Canvas canvas) {
    canvas.save();
    canvas.translate(142, 152);
    canvas.rotate(-.11);
    _card(canvas, const Rect.fromLTWH(-76, -88, 152, 176), 22, _paper);
    _roundedRect(canvas, const Rect.fromLTWH(-58, -69, 50, 51), 14, _mint);
    canvas.drawCircle(const Offset(-33, -51), 7, Paint()..color = _ink);
    canvas.drawArc(
      const Rect.fromLTWH(-45, -41, 24, 19),
      3.14,
      3.14,
      true,
      Paint()..color = _ink,
    );
    _lines(canvas, const Offset(5, -52), 45);
    for (var row = 0; row < 3; row++) {
      final y = -6.0 + row * 27;
      _roundedRect(
        canvas,
        Rect.fromLTWH(-58, y, 116, 21),
        7,
        const Color(0xFFEAF0E4),
      );
      canvas.drawCircle(
        Offset(-46, y + 10.5),
        3.5,
        Paint()..color = row == 1 ? _orange : _ink,
      );
      _roundedRect(
        canvas,
        Rect.fromLTWH(-35, y + 8, 45 + row * 8, 5),
        3,
        const Color(0xFF799282),
      );
    }
    canvas.restore();

    _card(canvas, const Rect.fromLTWH(190, 176, 64, 64), 20, _ink);
    final shield = Path()
      ..moveTo(222, 188)
      ..lineTo(239, 195)
      ..lineTo(239, 207)
      ..quadraticBezierTo(239, 219, 222, 229)
      ..quadraticBezierTo(205, 219, 205, 207)
      ..lineTo(205, 195)
      ..close();
    canvas.drawPath(shield, Paint()..color = _mint);
    final check = Path()
      ..moveTo(214, 208)
      ..lineTo(220, 214)
      ..lineTo(231, 202);
    canvas.drawPath(check, _stroke(_ink, 3));
  }

  void _scanner(Canvas canvas) {
    canvas.save();
    canvas.translate(150, 148);
    canvas.rotate(.10);
    _card(canvas, const Rect.fromLTWH(-60, -92, 120, 184), 23, _ink);
    _roundedRect(canvas, const Rect.fromLTWH(-52, -83, 104, 166), 16, _paper);
    _roundedRect(canvas, const Rect.fromLTWH(-16, -75, 32, 5), 3, _ink);
    _roundedRect(
      canvas,
      const Rect.fromLTWH(-42, -44, 84, 94),
      13,
      const Color(0xFFF1E6C8),
    );
    var x = -28.0;
    for (final width in [
      3.0,
      2.0,
      5.0,
      2.0,
      4.0,
      2.0,
      5.0,
      3.0,
      2.0,
      4.0,
      2.0,
    ]) {
      canvas.drawRect(Rect.fromLTWH(x, -22, width, 46), Paint()..color = _ink);
      x += width + 2;
    }
    for (final dx in [-1, 1]) {
      for (final dy in [-1, 1]) {
        final corner = Offset(dx * 37, dy * 32);
        final path = Path()
          ..moveTo(corner.dx, corner.dy - dy * 10)
          ..lineTo(corner.dx, corner.dy)
          ..lineTo(corner.dx - dx * 10, corner.dy);
        canvas.drawPath(path, _stroke(_ink, 2.5));
      }
    }
    canvas.drawLine(
      const Offset(-44, 3),
      const Offset(44, 3),
      _stroke(_orange, 4),
    );
    canvas.drawCircle(const Offset(0, 66), 5, _stroke(_ink, 1.5));
    canvas.restore();
  }

  void _directory(Canvas canvas) {
    canvas.save();
    canvas.translate(144, 138);
    canvas.rotate(-.09);
    _card(canvas, const Rect.fromLTWH(-81, -75, 162, 150), 22, _paper);
    _roundedRect(canvas, const Rect.fromLTWH(-68, -62, 136, 48), 12, _mint);
    _roundedRect(canvas, const Rect.fromLTWH(-26, -47, 52, 7), 2, _ink);
    for (var stripe = 0; stripe < 5; stripe++) {
      _roundedRect(
        canvas,
        Rect.fromLTWH(-30 + stripe * 12, -35, 12, 10),
        3,
        stripe.isEven ? _ink : _paper,
      );
    }
    for (var row = 0; row < 2; row++) {
      final y = row * 34.0;
      _roundedRect(
        canvas,
        Rect.fromLTWH(-68, y, 26, 24),
        6,
        const Color(0xFFEAF0E4),
      );
      _lines(canvas, Offset(-31, y + 4), 68);
    }
    canvas.restore();

    _card(canvas, const Rect.fromLTWH(148, 181, 108, 55), 16, _ink);
    _roundedRect(canvas, const Rect.fromLTWH(158, 191, 35, 35), 10, _mint);
    final pin = Path()
      ..moveTo(175.5, 219)
      ..quadraticBezierTo(166, 210, 166, 205)
      ..cubicTo(166, 193, 185, 193, 185, 205)
      ..quadraticBezierTo(185, 210, 175.5, 219)
      ..close();
    canvas.drawPath(pin, Paint()..color = _ink);
    canvas.drawCircle(const Offset(175.5, 204.5), 3, Paint()..color = _mint);
    _lines(canvas, const Offset(202, 201), 40, light: true);
  }

  void _sparkle(Canvas canvas, Offset center, double radius) {
    canvas.drawLine(
      center.translate(-radius, 0),
      center.translate(radius, 0),
      _stroke(_ink, 1.4),
    );
    canvas.drawLine(
      center.translate(0, -radius),
      center.translate(0, radius),
      _stroke(_ink, 1.4),
    );
  }

  void _lines(Canvas canvas, Offset start, double width, {bool light = false}) {
    _roundedRect(canvas, start & Size(width, 5), 3, light ? _paper : _ink);
    _roundedRect(
      canvas,
      start.translate(0, 11) & Size(width * .65, 4),
      2,
      light ? _mint : const Color(0xFF99ADA0),
    );
  }

  void _card(Canvas canvas, Rect rect, double radius, Color color) {
    final shape = RRect.fromRectAndRadius(rect, Radius.circular(radius));
    canvas.drawShadow(
      Path()..addRRect(shape),
      _ink.withValues(alpha: .38),
      8,
      false,
    );
    canvas.drawRRect(shape, Paint()..color = color);
  }

  void _roundedRect(Canvas canvas, Rect rect, double radius, Color color) {
    canvas.drawRRect(
      RRect.fromRectAndRadius(rect, Radius.circular(radius)),
      Paint()..color = color,
    );
  }

  Paint _stroke(Color color, double width) => Paint()
    ..color = color
    ..style = PaintingStyle.stroke
    ..strokeCap = StrokeCap.round
    ..strokeJoin = StrokeJoin.round
    ..strokeWidth = width;

  @override
  bool shouldRepaint(OnboardingIllustration oldDelegate) =>
      index != oldDelegate.index;
}
