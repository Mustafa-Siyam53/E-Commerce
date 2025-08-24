import 'package:flutter/material.dart';
import 'package:portfolio_e_commerce_flutter/View/Auth/auth_textfield.dart';
import 'package:portfolio_e_commerce_flutter/View/Auth/customAuthButton.dart';
import 'package:portfolio_e_commerce_flutter/View/Auth/outlinedCircles.dart';
import 'package:portfolio_e_commerce_flutter/View/viewConstants.dart';

class LoginScreen extends StatelessWidget {
  //final VoidCallback onTapSignUp;
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 25),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Welcome\nBack!',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                ),
              ),
              sizedBox20,
              CustomAuthTextField(
                hintText: 'Username or Email',
                icon: Icons.person,
              ),
              sizedBox20,
              CustomAuthTextField(
                hintText: 'Password',
                icon: Icons.lock,
                obscureText: true,
              ),
              sizedBox20,
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  InkWell(
                    onTap: () {},
                    child: Text(
                      'Forgot Password?',
                      style: TextStyle(
                        color: const Color(0xFFF83758),
                        fontSize: 16,
                      ),
                    ),
                  )
                ],
              ),
              sizedBox50,
              CustomAuthButton(
                text: 'Login',
                onTap: () {},
              ),
              sizedBox60,
              Center(
                child: Text(
                  '- OR Continue With -',
                  style: TextStyle(
                    color: Color(0xFF626262),
                  ),
                ),
              ),
              sizedBox20,
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CirclesForAuth(
                    imageLink: 'assets/Logos/googleLogo.svg',
                  ),
                  sizedBoxWidth10,
                  CirclesForAuth(
                    imageLink: 'assets/Logos/appleLogo.svg',
                  ),
                  sizedBoxWidth10,
                  CirclesForAuth(
                    imageLink: 'assets/Logos/facebookLogo.svg',
                  ),
                ],
              ),
              sizedBox40,
              Center(
                child: Text.rich(
                  TextSpan(
                    children: [
                      const TextSpan(
                        text: 'Create An Account ',
                        style: TextStyle(
                          fontSize: 18,
                          color: Color(0xFF626262),
                        ),
                      ),
                      WidgetSpan(
                        alignment: PlaceholderAlignment.middle,
                        child: GestureDetector(
                          onTap: () {},
                          child: Text(
                            'Sign Up',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFFF83758), // <-- Your hex color
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
