// widgets/footer_text.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
class FooterText extends StatelessWidget {
  final String text;
  final TextStyle style;
  final double topMargin;
  final double bottomMargin;

  const FooterText({
    super.key,
    required this.text,
    required this.style,
    required this.topMargin,
    required this.bottomMargin,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        top: topMargin,
        bottom: bottomMargin,
      ),
      child: Text(text, style: style),
    );
  }
}