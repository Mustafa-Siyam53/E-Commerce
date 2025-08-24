import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CirclesForAuth extends StatelessWidget {
  final String imageLink; // can be Icon or Image
  final VoidCallback? onTap; // optional click action
  final double size;

  const CirclesForAuth({
    super.key,
    required this.imageLink,
    this.onTap,
    this.size = 60, // default size
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(size / 2),
      onTap: onTap,
      child: Container(
        height: size,
        width: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.transparent, // background
          border: Border.all(color: const Color(0xFFF83758), width: 2),
        ),
        child: Center(
          child: SvgPicture.asset(
            imageLink,
            height: size * 0.5,
            width: size * 0.5,
            fit: BoxFit.contain,
          ),
        ),
      ),
    );
  }
}
