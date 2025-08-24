import 'package:flutter/material.dart';

class CustomAuthButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap; // 👈 callback parameter

  const CustomAuthButton({
    super.key,
    required this.text,
    required this.onTap, // 👈 make it required
  });

  @override
  Widget build(BuildContext context) {
    final borderRadius = BorderRadius.circular(4);
    return InkWell(
      onTap: onTap,
      borderRadius: borderRadius,
      child: Container(
        padding: const EdgeInsets.symmetric(
          vertical: 15,
        ),
        decoration: BoxDecoration(
          color: const Color(0xFFF83758),
          borderRadius: borderRadius,
        ),
        child: Center(
          child: Text(
            text,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
        ),
      ),
    );
  }
}
