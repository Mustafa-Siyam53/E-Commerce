import 'package:flutter/material.dart';

class CustomTrendingTextField extends StatefulWidget {
  const CustomTrendingTextField({
    super.key,
  });

  @override
  State<CustomTrendingTextField> createState() => _CustomAuthTextFieldState();
}

class _CustomAuthTextFieldState extends State<CustomTrendingTextField> {
  @override
  Widget build(BuildContext context) {
    return TextField(
      decoration: InputDecoration(
        suffixIcon: Icon(
          Icons.mic,
          color: Color(0xFF626262),
        ),
        prefixIcon: Icon(
          Icons.search,
          color: Color(0xFF626262),
        ),
        hintText: 'Search any Product',
        hintStyle: const TextStyle(color: Colors.grey),
        filled: true,
        fillColor: const Color.fromARGB(255, 242, 242, 242),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(
            color: Color(0xFFA8A8A9),
          ),
        ),
      ),
    );
  }
}
