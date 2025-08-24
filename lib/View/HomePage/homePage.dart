// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:portfolio_e_commerce_flutter/View/HomePage/customHomeTextField.dart';
import 'package:portfolio_e_commerce_flutter/View/SplashScreen/constantsOfSplash.dart';
import 'package:portfolio_e_commerce_flutter/View/viewConstants.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class ProductCard extends StatelessWidget {
  final String imagePath;
  final String title;
  final String description;
  final double price;
  final double oldPrice;
  final String discount;
  final double rating;
  final int reviews;

  const ProductCard({
    super.key,
    required this.imagePath,
    required this.title,
    required this.description,
    required this.price,
    required this.oldPrice,
    required this.discount,
    required this.rating,
    required this.reviews,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            blurRadius: 4,
            color: Colors.black.withOpacity(0.1),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(8)),
            child: Image.asset(
              imagePath,
              width: double.infinity,
              height: 180,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 14)),
                const SizedBox(height: 4),
                Text(
                  description,
                  softWrap: true,
                  maxLines: 2, // ✅ keep clean
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 13),
                ),
                const SizedBox(height: 4),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      Text(
                        "\$$price",
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, color: Colors.green),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        "\$$oldPrice",
                        style: const TextStyle(
                          decoration: TextDecoration.lineThrough,
                          color: Colors.grey,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        discount,
                        style: const TextStyle(color: Colors.red),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    // 4 full stars
                    ...List.generate(
                      4,
                      (_) =>
                          const Icon(Icons.star, size: 14, color: Colors.amber),
                    ),

                    // 1 half star
                    const Icon(Icons.star_half, size: 14, color: Colors.amber),

                    const SizedBox(width: 6),

                    Text("$rating ($reviews)"),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class HomePageScreen extends StatefulWidget {
  const HomePageScreen({super.key});

  @override
  State<HomePageScreen> createState() => _HomePageScreenState();
}

class _HomePageScreenState extends State<HomePageScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      setState(() {}); // rebuild to show/hide arrows
    });
  }

  @override
  Widget build(BuildContext context) {
    final PageController _pageController = PageController();
    List<String> titles = ['Beauty', 'Fashion', 'Kids', 'Mens', 'Womens'];
    List<String> imageLinks = [
      'assets/HomeScreen/1.png',
      'assets/HomeScreen/2.png',
      'assets/HomeScreen/3.png',
      'assets/HomeScreen/4.png',
      'assets/HomeScreen/5.png'
    ];

    Widget customSmallCard(final String text, final IconData iconData) {
      return Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: const Color.fromARGB(255, 251, 251, 251),
        ),
        child: Row(
          children: [
            Text(text),
            Icon(iconData),
          ],
        ),
      );
    }

    Widget customCircularCard(final String imageLink, final String text) {
      return Column(
        children: [
          CircleAvatar(
            radius: 30, // adjust size as needed
            backgroundImage: AssetImage(imageLink),
            backgroundColor: Colors.transparent, // optional
          ),
          SizedBox(height: 5),
          Text(text),
        ],
      );
    }

    Widget buildPageImage(String imagePath) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 2),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Stack(
            fit: StackFit.expand,
            children: [
              // Background image
              Image.asset(
                imagePath,
                fit: BoxFit.cover,
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: Padding(
                  padding: const EdgeInsets.only(left: 20),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        '50-40% OFF',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 28,
                        ),
                      ),
                      sizedBox5,
                      const Text(
                        'Now in (product)',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                        ),
                      ),
                      const Text(
                        'All colours',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                        ),
                      ),
                      sizedBox20,
                      OutlinedButton(
                        onPressed: () {},
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: Colors.white, width: 2),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 25,
                            vertical: 12,
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min, // keeps it compact
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: const [
                            Text(
                              'Shop Now',
                              style: TextStyle(
                                fontSize: 18,
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            sizedBoxWidth20,
                            Icon(
                              Icons.arrow_forward,
                              size: 18,
                              color: Colors.white,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }

    Widget dealOfTheDayCard({
      required String title,
      required String timeRemaining,
      required Color color,
      VoidCallback? onViewAll,
    }) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: color, // blue background
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Left side: Title + Timer
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Icon(
                      Icons.access_time,
                      color: Colors.white,
                      size: 18,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      timeRemaining,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ],
            ),

            // Right side: Button
            OutlinedButton(
              onPressed: onViewAll,
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Colors.white, width: 1.5),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: const [
                  Text(
                    'View all',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(width: 6), // space between text & icon
                  Icon(
                    Icons.arrow_forward,
                    size: 16,
                    color: Colors.white,
                  ),
                ],
              ),
            )
          ],
        ),
      );
    }

    return Scaffold(
      backgroundColor: Color(0xFFF9F9F9),
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.only(
            left: 5,
          ),
          child: Transform.scale(
            scale: 0.7, // 70% of original size
            child: SvgPicture.asset(
              'assets/SVG/drawerIcon.svg',
            ),
          ),
        ),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Flexible(
              flex: 6,
              child: Image.asset(
                '$splashAssetLink/logo.png',
                fit: BoxFit.contain,
                height: kToolbarHeight * 0.5,
              ),
            ),
            SizedBox(width: 8),
            Flexible(
              flex: 4,
              child: Text(
                'Stylish',
                style: TextStyle(
                  color: Color(0xFF4392F9),
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(
              right: 5,
            ),
            child: CircleAvatar(
              child: Icon(
                Icons.person,
              ),
            ),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: SingleChildScrollView(
          child: Column(
            children: [
              sizedBox20,
              CustomHomeTextField(),
              sizedBox20,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'All Featured',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Row(
                    children: [
                      customSmallCard(
                        'Sort',
                        Icons.swap_vert,
                      ),
                      sizedBoxWidth5,
                      customSmallCard(
                        'Filter',
                        Icons.filter_list,
                      ),
                    ],
                  ),
                ],
              ),
              sizedBox20,
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: List.generate(
                    titles.length * 2, // repeat twice
                    (index) {
                      final i =
                          index % titles.length; // loop back after first set
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8.0),
                        child: customCircularCard(imageLinks[i], titles[i]),
                      );
                    },
                  ),
                ),
              ),
              sizedBox20,
              SizedBox(
                height: 200,
                child: PageView(
                  controller: _pageController,
                  children: List.generate(
                    3,
                    (_) => buildPageImage('assets/HomeScreen/subCard.png'),
                  ),
                ),
              ),
              sizedBox20,
              SmoothPageIndicator(
                controller: _pageController,
                count: 3,
                effect: const WormEffect(
                  dotHeight: 12,
                  dotWidth: 12,
                  activeDotColor: Color(0xFFFFA3B3),
                  dotColor: Colors.grey,
                ),
              ),
              sizedBox10,
              dealOfTheDayCard(
                title: "Deal of the Day",
                timeRemaining: "22h 55m 20s remaining",
                color: const Color(0xFF4392F9),
                onViewAll: () {},
              ),
              sizedBox20,
              Stack(
                children: [
                  SingleChildScrollView(
                    controller: _scrollController,
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: List.generate(6, (index) {
                        return SizedBox(
                          width: MediaQuery.of(context).size.width / 2,
                          child: ProductCard(
                            imagePath: "assets/HomeScreen/blazzer.jpg",
                            title: "Men Blazzer",
                            description:
                                "Neque porro quisquam est qui dolorem ipsum quia",
                            price: 1500,
                            oldPrice: 2499,
                            discount: "40% Off",
                            rating: 4,
                            reviews: 56890,
                          ),
                        );
                      }),
                    ),
                  ),

                  // Back Arrow
                  Positioned(
                    left: 10,
                    top: 0,
                    bottom: 0,
                    child: Visibility(
                      visible: _scrollController.hasClients &&
                          _scrollController.offset > 200,
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.2),
                              blurRadius: 6,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: IconButton(
                          icon: const Icon(Icons.arrow_back_ios,
                              size: 20, color: Colors.black),
                          onPressed: () {
                            _scrollController.animateTo(
                              _scrollController.offset - 200,
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeOut,
                            );
                          },
                        ),
                      ),
                    ),
                  ),

                  // Forward Arrow
                  Positioned(
                    right: 10,
                    top: 0,
                    bottom: 0,
                    child: Visibility(
                      visible: _scrollController.hasClients &&
                          _scrollController.offset <
                              _scrollController.position.maxScrollExtent - 100,
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.2),
                              blurRadius: 6,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: IconButton(
                          icon: const Icon(Icons.arrow_forward_ios,
                              size: 20, color: Colors.black),
                          onPressed: () {
                            _scrollController.animateTo(
                              _scrollController.offset + 200,
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeOut,
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              sizedBox20,
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 8,
                      offset: Offset(0, 3),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    // 👇 Left image (replace with your asset path)
                    SizedBox(
                      width: 70,
                      height: 70,
                      child: Image.asset(
                        'assets/HomeScreen/offer.png', // <-- replace with your link
                        fit: BoxFit.contain,
                      ),
                    ),

                    sizedBoxWidth15,

                    // 👇 Right text
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Row(
                            children: [
                              Text(
                                "Special Offers ",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text("😱", style: TextStyle(fontSize: 18)),
                            ],
                          ),
                          SizedBox(height: 6),
                          Text(
                            "We make sure you get the offer you need at best prices",
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.black87,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              sizedBox20,
              dealOfTheDayCard(
                title: 'Trending Product',
                timeRemaining: 'Last Date 29/02/22',
                color: Color(0xFFFD6E87),
              ),
              sizedBox20,
              Container(
                width: double.infinity,
                height: 200,
                decoration: BoxDecoration(
                  color: Color(0xFFFD6E87).withOpacity(0.4),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // 👇 Shrink + shift image to left
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 5), // keep it closer to left edge
                      child: SizedBox(
                        width: 100, // control size of image (adjust as needed)
                        child: Image.asset(
                          'assets/HomeScreen/heels.png',
                          fit: BoxFit.contain, // keep aspect ratio
                        ),
                      ),
                    ),

                    const SizedBox(width: 10), // spacing between image & text

                    Expanded(
                      // text gets the remaining space
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            'Flat and Heels',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                          sizedBox5,
                          Text(
                            'Stand a chance to get rewarded',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.normal,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                          sizedBox10,
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              GestureDetector(
                                onTap: () {
                                  // your action here
                                },
                                child: Container(
                                  margin: const EdgeInsets.only(
                                    right: 10,
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 20, vertical: 12),
                                  decoration: BoxDecoration(
                                    color: Color(
                                        0xFFFD6E87), // same pink/red color
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: const [
                                      Text(
                                        "Visit now",
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      sizedBoxWidth5,
                                      Icon(
                                        Icons.arrow_forward,
                                        color: Colors.white,
                                        size: 18,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              sizedBox20,
            ],
          ),
        ),
      ),
    );
  }
}
