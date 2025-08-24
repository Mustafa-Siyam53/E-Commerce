import 'package:flutter/material.dart';
import 'package:portfolio_e_commerce_flutter/View/Auth/auth_textfield.dart';
import 'package:portfolio_e_commerce_flutter/View/Auth/customAuthButton.dart';
import 'package:portfolio_e_commerce_flutter/View/viewConstants.dart';

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Forgot\nPassword?',
              style: TextStyle(
                color: Colors.black,
                fontSize: 40,
                fontWeight: FontWeight.bold,
              ),
            ),
            sizedBox20,
            CustomAuthTextField(
              hintText: 'Enter your email address',
              icon: Icons.email,
            ),
            sizedBox20,
            Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: '* ',
                    style: TextStyle(
                      color: Color(0xFFF83758),
                    ),
                  ),
                  TextSpan(
                    text:
                        'We will send you a message to set or reset\n your new password',
                    style: TextStyle(
                      color: Color(0xFF626262),
                    ),
                  ),
                ],
              ),
            ),
            sizedBox40,
            CustomAuthButton(
              text: 'Submit',
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }
}
