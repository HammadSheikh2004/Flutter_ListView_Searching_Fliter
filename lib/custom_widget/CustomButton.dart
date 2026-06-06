import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final double mHeight;
  final double mWidth;
  final String text;
  final Color backgroundColor;
  final Color textColor;
  final double borderRadius;
  final VoidCallback onPressed;
  const CustomButton({
    super.key,
    required this.mHeight,
    required this.mWidth,
    required this.text,
    this.backgroundColor = Colors.blue,
    this.textColor = Colors.white,
    this.borderRadius = 8.0,
    required this.onPressed
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: backgroundColor,
      borderRadius: BorderRadius.circular(borderRadius),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(borderRadius),
          child: Text(text,
            style: TextStyle(color: textColor, fontWeight: FontWeight.bold, fontSize: 17), ),
        ),
      ),
    );
  }
}
