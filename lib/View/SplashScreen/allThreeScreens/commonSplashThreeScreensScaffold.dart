// import 'package:flutter/material.dart';
// import 'package:portfolio_e_commerce_flutter/View/SplashScreen/constantsOfSplash.dart';
// import 'package:portfolio_e_commerce_flutter/View/viewConstants.dart';
// import 'package:smooth_page_indicator/smooth_page_indicator.dart';

// class CommonSplashThreeScreensScaffold extends StatefulWidget {
//   const CommonSplashThreeScreensScaffold({super.key});

//   @override
//   State<CommonSplashThreeScreensScaffold> createState() =>
//       _CommonSplashThreeScreensScaffoldState();
// }

// class _CommonSplashThreeScreensScaffoldState
//     extends State<CommonSplashThreeScreensScaffold> {
//   int currentPage = 0;
//   final PageController _controller = PageController();

//   final List<String> boldText = [
//     "Choose Products",
//     "Make Payment",
//     "Get Your Order",
//   ];

//   final String subText =
//       'Amet minim mollit non deserunt ullamco est sit aliqua dolor do amet sint. Velit officia consequat duis enim velit mollit.';

//   final List<String> imagesPageLink = [
//     '$splashAssetLink/1.png',
//     '$splashAssetLink/2.png',
//     '$splashAssetLink/3.png',
//   ];

//   @override
//   void initState() {
//     super.initState();
//     _controller.addListener(() {
//       setState(() {
//         currentPage = _controller.page!.round();
//       });
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Column(
//         children: [
//           Padding(
//             padding: const EdgeInsets.symmetric(vertical: 50, horizontal: 15),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text.rich(
//                   TextSpan(
//                     children: [
//                       TextSpan(
//                         text: '${currentPage + 1}',
//                         style: const TextStyle(
//                           color: Colors.black,
//                           fontSize: 20,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                       const TextSpan(
//                         text: '/3',
//                         style: TextStyle(
//                           color: Colors.grey,
//                           fontSize: 20,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 Visibility(
//                   visible: currentPage != 2,
//                   maintainSize: true,
//                   maintainAnimation: true,
//                   maintainState: true,
//                   child: InkWell(
//                     onTap: () {
//                       // _controller.animateToPage(
//                       //   2,
//                       //   duration: const Duration(milliseconds: 500),
//                       //   curve: Curves.easeInOut,
//                       // );
//                     },
//                     child: const Text(
//                       'Skip',
//                       style: TextStyle(
//                         color: Colors.black,
//                         fontSize: 20,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),

//           // PageView for smooth swipe
//           Expanded(
//             child: PageView.builder(
//               controller: _controller,
//               itemCount: boldText.length,
//               itemBuilder: (context, index) {
//                 return Padding(
//                   padding:
//                       const EdgeInsets.symmetric(horizontal: 40, vertical: 50),
//                   child: Column(
//                     children: [
//                       Image.asset(imagesPageLink[index]),
//                       Text(
//                         boldText[index],
//                         style: const TextStyle(
//                           color: Colors.black,
//                           fontWeight: FontWeight.bold,
//                           fontSize: 30,
//                         ),
//                       ),
//                       sizedBox10,
//                       Text(
//                         textAlign: TextAlign.center,
//                         subText,
//                         style: const TextStyle(
//                           color: Color(0xFF949495),
//                         ),
//                       ),
//                     ],
//                   ),
//                 );
//               },
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 15),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 next_prev_getStarted(
//                   isPrevNotRequired: currentPage == 0,
//                   text: 'Prev',
//                   onTap: () {
//                     if (currentPage > 0) {
//                       // _controller.previousPage(
//                       //   duration: const Duration(milliseconds: 300),
//                       //   curve: Curves.easeInOut,
//                       // );
//                     }
//                   },
//                 ),
//                 SmoothPageIndicator(
//                   controller: _controller,
//                   count: boldText.length,
//                   effect: const ExpandingDotsEffect(
//                     dotHeight: 8,
//                     dotWidth: 8,
//                     activeDotColor: Color(0xFFF83758),
//                     dotColor: Color(0xFFC4C4C4),
//                   ),
//                 ),
//                 next_prev_getStarted(
//                   text: currentPage == boldText.length - 1
//                       ? 'Get Started'
//                       : 'Next',
//                   onTap: () {
//                     // if (currentPage < boldText.length - 1) {
//                     //   _controller.nextPage(
//                     //     duration: const Duration(milliseconds: 300),
//                     //     curve: Curves.easeInOut,
//                     //   );
//                     // }
//                   },
//                 ),
//               ],
//             ),
//           ),
//           sizedBox30,
//         ],
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:portfolio_e_commerce_flutter/View/SplashScreen/constantsOfSplash.dart';
import 'package:portfolio_e_commerce_flutter/View/viewConstants.dart';

final List<String> boldText = [
  "Choose Products",
  "Make Payment",
  "Get Your Order",
];

final String subText =
    'Amet minim mollit non deserunt ullamco est sit aliqua dolor do amet sint. Velit officia consequat duis enim velit mollit.';

final List<String> imagesPageLink = [
  '$splashAssetLink/1.png',
  '$splashAssetLink/2.png',
  '$splashAssetLink/3.png',
];

class Splash1 extends StatelessWidget {
  const Splash1({super.key});

  @override
  Widget build(BuildContext context) {
    final int currentPage = 0;
    final int index = 0;
    return Scaffold(
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 50, horizontal: 15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: '${currentPage + 1}',
                        style: const TextStyle(
                          color: Colors.black,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const TextSpan(
                        text: '/3',
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 20,
                        ),
                      ),
                    ],
                  ),
                ),
                Visibility(
                  visible: currentPage != 2,
                  maintainSize: true,
                  maintainAnimation: true,
                  maintainState: true,
                  child: InkWell(
                    onTap: () {
                      // _controller.animateToPage(
                      //   2,
                      //   duration: const Duration(milliseconds: 500),
                      //   curve: Curves.easeInOut,
                      // );
                    },
                    child: const Text(
                      'Skip',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // PageView for smooth swipe
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 50),
              child: Column(
                children: [
                  Image.asset(imagesPageLink[index]),
                  Text(
                    boldText[index],
                    style: const TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 30,
                    ),
                  ),
                  sizedBox10,
                  Text(
                    textAlign: TextAlign.center,
                    subText,
                    style: const TextStyle(
                      color: Color(0xFF949495),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                next_prev_getStarted(
                  isPrevNotRequired: currentPage == 0,
                  text: 'Prev',
                  onTap: () {
                    if (currentPage > 0) {
                      // _controller.previousPage(
                      //   duration: const Duration(milliseconds: 300),
                      //   curve: Curves.easeInOut,
                      // );
                    }
                  },
                ),
                next_prev_getStarted(
                  text: currentPage == boldText.length - 1
                      ? 'Get Started'
                      : 'Next',
                  onTap: () {
                    // if (currentPage < boldText.length - 1) {
                    //   _controller.nextPage(
                    //     duration: const Duration(milliseconds: 300),
                    //     curve: Curves.easeInOut,
                    //   );
                    // }
                  },
                ),
              ],
            ),
          ),
          sizedBox30,
        ],
      ),
    );
  }
}

class Splash2 extends StatelessWidget {
  const Splash2({super.key});

  @override
  Widget build(BuildContext context) {
    final int currentPage = 1;
    final int index = 1;
    return Scaffold(
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 50, horizontal: 15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: '${currentPage + 1}',
                        style: const TextStyle(
                          color: Colors.black,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const TextSpan(
                        text: '/3',
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 20,
                        ),
                      ),
                    ],
                  ),
                ),
                Visibility(
                  visible: currentPage != 2,
                  maintainSize: true,
                  maintainAnimation: true,
                  maintainState: true,
                  child: InkWell(
                    onTap: () {
                      // _controller.animateToPage(
                      //   2,
                      //   duration: const Duration(milliseconds: 500),
                      //   curve: Curves.easeInOut,
                      // );
                    },
                    child: const Text(
                      'Skip',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // PageView for smooth swipe
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 50),
              child: Column(
                children: [
                  Image.asset(imagesPageLink[index]),
                  Text(
                    boldText[index],
                    style: const TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 30,
                    ),
                  ),
                  sizedBox10,
                  Text(
                    textAlign: TextAlign.center,
                    subText,
                    style: const TextStyle(
                      color: Color(0xFF949495),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                next_prev_getStarted(
                  isPrevNotRequired: currentPage == 0,
                  text: 'Prev',
                  onTap: () {
                    if (currentPage > 0) {
                      // _controller.previousPage(
                      //   duration: const Duration(milliseconds: 300),
                      //   curve: Curves.easeInOut,
                      // );
                    }
                  },
                ),
                next_prev_getStarted(
                  text: currentPage == boldText.length - 1
                      ? 'Get Started'
                      : 'Next',
                  onTap: () {
                    // if (currentPage < boldText.length - 1) {
                    //   _controller.nextPage(
                    //     duration: const Duration(milliseconds: 300),
                    //     curve: Curves.easeInOut,
                    //   );
                    // }
                  },
                ),
              ],
            ),
          ),
          sizedBox30,
        ],
      ),
    );
  }
}

class Splash3 extends StatelessWidget {
  const Splash3({super.key});

  @override
  Widget build(BuildContext context) {
    final int currentPage = 2;
    final int index = 2;
    return Scaffold(
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 50, horizontal: 15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: '${currentPage + 1}',
                        style: const TextStyle(
                          color: Colors.black,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const TextSpan(
                        text: '/3',
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 20,
                        ),
                      ),
                    ],
                  ),
                ),
                Visibility(
                  visible: currentPage != 2,
                  maintainSize: true,
                  maintainAnimation: true,
                  maintainState: true,
                  child: InkWell(
                    onTap: () {
                      // _controller.animateToPage(
                      //   2,
                      //   duration: const Duration(milliseconds: 500),
                      //   curve: Curves.easeInOut,
                      // );
                    },
                    child: const Text(
                      'Skip',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // PageView for smooth swipe
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 50),
              child: Column(
                children: [
                  Image.asset(imagesPageLink[index]),
                  Text(
                    boldText[index],
                    style: const TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 30,
                    ),
                  ),
                  sizedBox10,
                  Text(
                    textAlign: TextAlign.center,
                    subText,
                    style: const TextStyle(
                      color: Color(0xFF949495),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                next_prev_getStarted(
                  isPrevNotRequired: currentPage == 0,
                  text: 'Prev',
                  onTap: () {
                    if (currentPage > 0) {
                      // _controller.previousPage(
                      //   duration: const Duration(milliseconds: 300),
                      //   curve: Curves.easeInOut,
                      // );
                    }
                  },
                ),
                next_prev_getStarted(
                  text: currentPage == boldText.length - 1
                      ? 'Get Started'
                      : 'Next',
                  onTap: () {
                    // if (currentPage < boldText.length - 1) {
                    //   _controller.nextPage(
                    //     duration: const Duration(milliseconds: 300),
                    //     curve: Curves.easeInOut,
                    //   );
                    // }
                  },
                ),
              ],
            ),
          ),
          sizedBox30,
        ],
      ),
    );
  }
}
