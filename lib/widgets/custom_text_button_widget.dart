import 'package:flutter/material.dart';

class CustomTextButton extends StatelessWidget {
  final String title;
  final VoidCallback onTap;
  final Color color;
  final double? fontSize;
  final FontWeight fontWeight;
  final TextAlign textAlign;

  const CustomTextButton({
    super.key,
    required this.title,
    required this.onTap,
    this.color = Colors.orange,
    this.fontSize,
    this.fontWeight = FontWeight.w600,
    this.textAlign = TextAlign.start,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return GestureDetector(
      onTap: onTap,
      child: Text(
        title,
        textAlign: textAlign,
        style: TextStyle(
          color: color,
          fontWeight: fontWeight,
          fontSize: fontSize ?? width * 0.04, // responsive
        ),
      ),
    );
  }
}
