import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:portfolio_e_commerce_flutter/View/Auth/AuthScreens/forgotPassword.dart';
import 'package:portfolio_e_commerce_flutter/View/Auth/AuthScreens/loginScreen.dart';
import 'package:portfolio_e_commerce_flutter/View/Auth/AuthScreens/registerScreen.dart';
import 'package:portfolio_e_commerce_flutter/View/Checkout/checkout.dart';
import 'package:portfolio_e_commerce_flutter/View/GetStarted/getStarted.dart';
import 'package:portfolio_e_commerce_flutter/View/HomePage/homePage.dart';
import 'package:portfolio_e_commerce_flutter/View/Profile/profile.dart';
import 'package:portfolio_e_commerce_flutter/View/Shipping/shipping.dart';
import 'package:portfolio_e_commerce_flutter/View/SplashScreen/allThreeScreens/commonSplashThreeScreensScaffold.dart';
import 'package:portfolio_e_commerce_flutter/View/SplashScreen/splashScreen.dart';
import 'package:portfolio_e_commerce_flutter/View/TrendingProducts/trendingProducts.dart';

class OneMainScreen extends StatefulWidget {
  const OneMainScreen({super.key});

  @override
  State<OneMainScreen> createState() => _OneMainScreenState();
}

class _OneMainScreenState extends State<OneMainScreen> {
  int currentIndex = 0;

  final List<Widget> widgetList = [
    SplashScreen(),
    Splash1(),
    Splash2(),
    Splash3(),
    LoginScreen(),
    RegisterScreen(),
    ForgotPasswordScreen(),
    GetStartedScreen(),
    HomePageScreen(),
    TrendingproductsScreen(),
    ProfileScreen(),
    CheckoutPage(),
    ShippingScreen(),
  ];

  Widget buildPositionedArrow({
    required bool isLeft,
    required VoidCallback onTap,
  }) {
    return Positioned(
      top: 0,
      bottom: 0,
      left: isLeft ? 20 : null,
      right: isLeft ? null : 20,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.blue.withOpacity(0.7),
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.white.withOpacity(0.2),
                blurRadius: 6,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Icon(
            isLeft ? Icons.arrow_back_ios : Icons.arrow_forward_ios,
            size: 20,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  Widget buildPositionedIndicator() {
    return Positioned(
      left: 0,
      right: 0,
      bottom: 20,
      child: Center(
        child: AnimatedSmoothIndicator(
          activeIndex: currentIndex,
          count: widgetList.length,
          effect: ExpandingDotsEffect(
            dotHeight: 8,
            dotWidth: 8,
            dotColor: Colors.black45,
            activeDotColor: const Color(0xFFF83758),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        widgetList[currentIndex],
        buildPositionedArrow(
          isLeft: true,
          onTap: () {
            setState(() {
              if (currentIndex > 0) currentIndex--;
            });
          },
        ),
        buildPositionedArrow(
          isLeft: false,
          onTap: () {
            setState(() {
              if (currentIndex < widgetList.length - 1) currentIndex++;
            });
          },
        ),
        buildPositionedIndicator(),
      ],
    );
  }
}
