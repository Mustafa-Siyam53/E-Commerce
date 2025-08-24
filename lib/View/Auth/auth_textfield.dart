import 'package:flutter/material.dart';
import 'package:portfolio_e_commerce_flutter/View/viewConstants.dart';

class CustomAuthTextField extends StatefulWidget {
  final String hintText;
  final IconData icon;
  final bool obscureText;
  final TextEditingController? controller;

  const CustomAuthTextField({
    super.key,
    required this.hintText,
    required this.icon,
    this.obscureText = false,
    this.controller,
  });

  @override
  State<CustomAuthTextField> createState() => _CustomAuthTextFieldState();
}

class _CustomAuthTextFieldState extends State<CustomAuthTextField> {
  bool isVisibilityEnabled = true;
  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: widget.controller,
      obscureText: widget.obscureText ? isVisibilityEnabled == false : true,
      decoration: InputDecoration(
        prefixIcon: Icon(
          widget.icon,
          color: Color(0xFF626262),
        ),
        hintText: widget.hintText,
        hintStyle: const TextStyle(color: Colors.grey),
        filled: true,
        fillColor: Colors.grey.shade200,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(
            color: Color(0xFFA8A8A9),
          ),
        ),
        suffixIcon: widget.obscureText == false
            ? sizedBoxShrink
            : IconButton(
                onPressed: () {
                  setState(() {
                    isVisibilityEnabled = !isVisibilityEnabled;
                  });
                },
                icon: Icon(
                  isVisibilityEnabled
                      ? Icons.visibility
                      : Icons.visibility_off_outlined,
                  color: Color(0xFF626262),
                ),
              ),
      ),
    );
  }
}
