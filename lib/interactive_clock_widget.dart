// main.dart
// Interactive clock for Flutter
// - Two draggable hands (hour and minute)
// - On release, prints the selected time and shows it in a text label

import 'dart:math';

import 'package:flutter/material.dart';

class InteractiveClockPage extends StatelessWidget {
  const InteractiveClockPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(child: InteractiveClock());
  }
}

class InteractiveClock extends StatefulWidget {
  const InteractiveClock({super.key});

  @override
  State<InteractiveClock> createState() => _InteractiveClockState();
}

class _InteractiveClockState extends State<InteractiveClock> {
  // Angles in radians, 0 points to 12 o'clock and increases clockwise
  double _hourAngle = 0.0; // 0..2pi
  double _minuteAngle = 0.0;

  // Which hand is currently dragged: 'hour', 'minute', or null
  String? _activeHand;

  // Last printed time string (displayed under the clock)
  String _lastTime = '';

  // Size of the clock will be set in the layout; used for coordinate transforms
  Offset _center = Offset.zero;
  double _radius = 0.0;

  @override
  void initState() {
    super.initState();
    // Initialize to current time
    final now = DateTime.now();
    _minuteAngle = _valueToAngle(now.minute.toDouble(), 60);
    // Hour angle accounts for minutes
    final hourValue = (now.hour % 12) + now.minute / 60.0;
    _hourAngle = _valueToAngle(hourValue, 12);
    _lastTime = _formatTimeFromAngles(_hourAngle, _minuteAngle);
  }

  // Convert a cyclic value (0..max) to angle in radians where 0 is up/12 o'clock
  double _valueToAngle(double value, double max) {
    return (value / max) * 2 * pi;
  }

  // Convert angle (radians) to a value in range 0..max
  double _angleToValue(double angle, double max) {
    // Ensure angle is positive between 0..2pi
    var a = angle % (2 * pi);
    if (a < 0) a += 2 * pi;
    return a / (2 * pi) * max;
  }

  // Format time based on the hands' angles. Hour is computed with minute fraction.
  String _formatTimeFromAngles(double hourAngle, double minuteAngle) {
    final minuteValue = _angleToValue(minuteAngle, 60);
    final minute = minuteValue.round() % 60;

    final hourValueRaw = _angleToValue(hourAngle, 12);
    // Round hour considering minutes
    final hour = hourValueRaw.floor() % 12 + (minute >= 60 ? 1 : 0);
    final displayHour = (hour == 0) ? 12 : hour; // 12-hour display

    final hh = displayHour.toString().padLeft(2, '0');
    final mm = minute.toString().padLeft(2, '0');
    return '$hh:$mm';
  }

  // Determine which hand is closer to the touch point
  String _hitTestHand(Offset localPosition) {
    final touchVec = localPosition - _center;
    final touchAngle =
        atan2(touchVec.dy, touchVec.dx) + pi / 2; // convert so 0 is up

    // Convert angles to points on circle for distance comparison
    final hourPoint = _angleToPoint(_hourAngle, _radius);
    final minutePoint = _angleToPoint(_minuteAngle, _radius);

    final hourDist = (hourPoint - localPosition).distance;
    final minuteDist = (minutePoint - localPosition).distance;

    // Choose the nearer hand; add a bias toward minute if very close
    return (minuteDist <= hourDist) ? 'minute' : 'hour';
  }

  // Convert angle to a point on the clock face (relative to top-left of the painter)
  Offset _angleToPoint(double angle, double radius) {
    final a = angle - pi / 2; // convert so angle 0 points to x-axis
    final x = _center.dx + cos(a) * radius;
    final y = _center.dy + sin(a) * radius;
    return Offset(x, y);
  }

  void _onPanStart(DragStartDetails details) {
    final local = details.localPosition;
    setState(() {
      _activeHand = _hitTestHand(local);
    });
  }

  void _onPanUpdate(DragUpdateDetails details) {
    if (_activeHand == null) return;
    final local = details.localPosition;
    final vec = local - _center;
    // angle where 0 is up; atan2 returns angle where 0 is x-axis
    var angle = atan2(vec.dy, vec.dx) + pi / 2;

    setState(() {
      if (_activeHand == 'minute') {
        _minuteAngle = angle;
      } else if (_activeHand == 'hour') {
        _hourAngle = angle;
      }
    });
  }

  void _onPanEnd(DragEndDetails details) {
    if (_activeHand == null) return;

    // Snap minute to nearest minute and update hour to reflect minute fraction if dragging minute
    final minuteValue = _angleToValue(_minuteAngle, 60).round() % 60;
    _minuteAngle = _valueToAngle(minuteValue.toDouble(), 60);

    // Hour should reflect minutes fraction
    final hourValueRaw = _angleToValue(_hourAngle, 12);
    final hourFloor = hourValueRaw.floor();
    // Preserve hour floor but adjust fractional part from minute
    final hourWithMinFraction = (hourFloor % 12) + (minuteValue / 60.0);
    _hourAngle = _valueToAngle(hourWithMinFraction, 12);

    final timeStr = _formatTimeFromAngles(_hourAngle, _minuteAngle);

    // Print the time (user requested print on release)
    debugPrint('Selected time: $timeStr');

    setState(() {
      _lastTime = timeStr;
      _activeHand = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final size = min(constraints.maxWidth, constraints.maxHeight) * 0.9;
        final radius = size / 2 * 0.9;

        // Use the actual painted widget size as center/radius (relative to local coordinates)
        _center = Offset(size / 2, size / 2);
        _radius = radius;

        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: size,
              height: size,
              child: GestureDetector(
                onPanStart: _onPanStart,
                onPanUpdate: _onPanUpdate,
                onPanEnd: _onPanEnd,
                child: CustomPaint(
                  painter: _ClockPainter(
                    hourAngle: _hourAngle,
                    minuteAngle: _minuteAngle,
                    activeHand: _activeHand,
                  ),
                  child: Container(),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Ausgewählte Zeit: $_lastTime',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            const Text(
              'Ziehe einen Zeiger und lasse los, um die Zeit auszugeben.',
              style: TextStyle(fontSize: 12),
            ),
          ],
        );
      },
    );
  }
}

class _ClockPainter extends CustomPainter {
  final double hourAngle;
  final double minuteAngle;
  final String? activeHand;

  _ClockPainter({
    required this.hourAngle,
    required this.minuteAngle,
    required this.activeHand,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = min(size.width, size.height) / 2 * 0.9;

    final paint = Paint()..style = PaintingStyle.fill;

    // Clock face
    paint.color = Colors.white;
    canvas.drawCircle(center, radius, paint);

    paint
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..color = Colors.black;
    canvas.drawCircle(center, radius, paint);

    // Draw hour markers
    final markerPaint = Paint()
      ..color = Colors.black
      ..strokeWidth = 2;

    for (int i = 0; i < 12; i++) {
      final a = i * 2 * pi / 12 - pi / 2;
      final p1 = Offset(
        center.dx + cos(a) * (radius * 0.9),
        center.dy + sin(a) * (radius * 0.9),
      );
      final p2 = Offset(
        center.dx + cos(a) * (radius * 0.8),
        center.dy + sin(a) * (radius * 0.8),
      );
      canvas.drawLine(p1, p2, markerPaint);
    }

    // Minute hand
    final minutePaint = Paint()
      ..color = (activeHand == 'minute') ? Colors.blueAccent : Colors.black
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;

    final minuteAngleAdjusted = minuteAngle - pi / 2;
    final minuteHandEnd = Offset(
      center.dx + cos(minuteAngleAdjusted) * radius * 0.75,
      center.dy + sin(minuteAngleAdjusted) * radius * 0.75,
    );
    canvas.drawLine(center, minuteHandEnd, minutePaint);

    // Hour hand
    final hourPaint = Paint()
      ..color = (activeHand == 'hour') ? Colors.deepOrange : Colors.black
      ..strokeWidth = 6
      ..strokeCap = StrokeCap.round;

    final hourAngleAdjusted = hourAngle - pi / 2;
    final hourHandEnd = Offset(
      center.dx + cos(hourAngleAdjusted) * radius * 0.5,
      center.dy + sin(hourAngleAdjusted) * radius * 0.5,
    );
    canvas.drawLine(center, hourHandEnd, hourPaint);

    // center dot
    final centerPaint = Paint()..color = Colors.black;
    canvas.drawCircle(center, 6, centerPaint);
  }

  @override
  bool shouldRepaint(covariant _ClockPainter oldDelegate) {
    return oldDelegate.hourAngle != hourAngle ||
        oldDelegate.minuteAngle != minuteAngle ||
        oldDelegate.activeHand != activeHand;
  }
}
