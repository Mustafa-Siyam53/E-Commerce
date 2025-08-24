import 'package:flutter/material.dart';
import 'package:portfolio_e_commerce_flutter/View/SplashScreen/constantsOfSplash.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final Color theColor = Color(0xFFF83758);
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                flex: 6,
                child: Image.asset(
                  '$splashAssetLink/logo.png',
                ),
              ),
              Expanded(
                flex: 4,
                child: Text(
                  'Stylish',
                  style: TextStyle(color: theColor, fontSize: 50),
                ),
              )
            ],
          )
        ],
      ),
    );
  }
}
