import 'package:flutter/material.dart';

class AppColors {
  static const primary = Color(0xFF256B4F);
  static const light = Color(0xFF63A98A);
  static const background = Color(0xFFF8FBFA);
  static const waveBack = Color(0x55A9D3C0);
  static const waveFront = Color(0x887FBBA0);
}

/// Form validation functions
class Validators {
  static String? requiredField(String? value, String field) {
    if (value == null || value.trim().isEmpty) {
      return '$field is required';
    }
    return null;
  }

  static String? email(String? value) {
    final empty = requiredField(value, 'Email');
    if (empty != null) return empty;
    final pattern = RegExp(r'^[\w.+-]+@[\w-]+(\.[\w-]+)+$');
    return pattern.hasMatch(value!.trim()) ? null : 'Enter a valid email';
  }

  static String? phone(String? value) {
    final empty = requiredField(value, 'Phone number');
    if (empty != null) return empty;
    final pattern = RegExp(r'^05[69]\d{7}$');
    return pattern.hasMatch(value!.trim())
        ? null
        : 'Enter 10 digits starting with 059 or 056';
  }

  static String? password(String? value) {
    if (value == null || value.isEmpty) return 'Password is required';
    return value.length >= 6 ? null : 'At least 6 characters';
  }
}

/// The logo: group of people with a curved line under it
class AppLogo extends StatelessWidget {
  final double size;

  const AppLogo({super.key, this.size = 100});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size * 0.85,
      child: Stack(
        alignment: Alignment.topCenter,
        children: [
          Icon(Icons.groups, size: size, color: AppColors.primary),
          Positioned(
            bottom: 0,
            child: CustomPaint(
              size: Size(size * 0.85, size * 0.14),
              painter: _CurvePainter(),
            ),
          ),
        ],
      ),
    );
  }
}

class _CurvePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..moveTo(0, 0)
      ..quadraticBezierTo(size.width / 2, size.height * 1.8, size.width, 0);

    canvas.drawPath(
      path,
      Paint()
        ..color = AppColors.light
        ..style = PaintingStyle.stroke
        ..strokeWidth = size.height * 0.35
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// White background with green waves at the bottom
class WaveBackground extends StatelessWidget {
  final Widget child;

  const WaveBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          height: 130,
          child: CustomPaint(painter: _WavePainter()),
        ),
        Positioned.fill(child: SafeArea(child: child)),
      ],
    );
  }
}

class _WavePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final back = Path()
      ..moveTo(0, h * 0.25)
      ..cubicTo(w * 0.3, 0, w * 0.6, h * 0.9, w, h * 0.35)
      ..lineTo(w, h)
      ..lineTo(0, h)
      ..close();

    final front = Path()
      ..moveTo(0, h * 0.7)
      ..cubicTo(w * 0.35, h * 0.2, w * 0.65, h, w, h * 0.65)
      ..lineTo(w, h)
      ..lineTo(0, h)
      ..close();

    canvas.drawPath(back, Paint()..color = AppColors.waveBack);
    canvas.drawPath(front, Paint()..color = AppColors.waveFront);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Shared style for all text fields
InputDecoration fieldDecoration(String hint, IconData icon, {Widget? suffix}) {
  OutlineInputBorder border(Color color) => OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: color),
      );

  return InputDecoration(
    hintText: hint,
    prefixIcon: Icon(icon, size: 20),
    suffixIcon: suffix,
    filled: true,
    fillColor: Colors.white,
    contentPadding: const EdgeInsets.symmetric(vertical: 14),
    enabledBorder: border(const Color(0xFFE3EBE7)),
    focusedBorder: border(AppColors.primary),
    errorBorder: border(Colors.red),
    focusedErrorBorder: border(Colors.red),
  );
}

/// Main green button
class PrimaryButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final IconData? icon;

  const PrimaryButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(text, style: const TextStyle(fontSize: 16)),
            if (icon != null) ...[
              const SizedBox(width: 8),
              Icon(icon, size: 18),
            ],
          ],
        ),
      ),
    );
  }
}

void showMessage(BuildContext context, String message) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));
}
