import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:portfolio_e_commerce_flutter/View/TrendingProducts/customTrendingTextField.dart';
import 'package:portfolio_e_commerce_flutter/View/viewConstants.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import '../SplashScreen/constantsOfSplash.dart';

class ProductCard extends StatelessWidget {
  final String imagePath;
  final String title;
  final String description;
  final double price;
  final double rating;
  final int reviews;

  const ProductCard({
    super.key,
    required this.imagePath,
    required this.title,
    required this.description,
    required this.price,
    required this.rating,
    required this.reviews,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 👇 Image with dynamic height (no fixed height)
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
            child: Image.asset(
              imagePath,
              fit: BoxFit.cover,
            ),
          ),

          // 👇 Content
          Padding(
            padding: const EdgeInsets.all(8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Colors.black54,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 6),
                Text(
                  "₹${price.toStringAsFixed(0)}",
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),

                // 👇 Rating + reviews
                Row(
                  children: [
                    ...List.generate(
                      5,
                      (index) => Icon(
                        index < rating.floor() ? Icons.star : Icons.star_border,
                        color: Colors.amber,
                        size: 16,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      "${reviews.toString()}",
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.black54,
                      ),
                    ),
                  ],
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}

class TrendingproductsScreen extends StatelessWidget {
  const TrendingproductsScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
              CustomTrendingTextField(),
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
              MasonryGridView.count(
                crossAxisCount: 2,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
                itemCount: products.length,
                shrinkWrap: true, // 👈 makes grid take only needed height
                physics:
                    NeverScrollableScrollPhysics(), // 👈 disable its own scroll
                itemBuilder: (context, index) {
                  final product = products[index];
                  return ProductCard(
                    imagePath: product.imagePath,
                    title: product.title,
                    description: product.description,
                    price: product.price,
                    rating: product.rating,
                    reviews: product.reviews,
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class Product {
  final String imagePath;
  final String title;
  final String description;
  final double price;
  final double rating;
  final int reviews;

  Product({
    required this.imagePath,
    required this.title,
    required this.description,
    required this.price,
    required this.rating,
    required this.reviews,
  });
}

List<Product> products = [
  Product(
    imagePath: "assets/TrendingScreen/1.png",
    title: "Black Winter Jacket",
    description: "Autumn And Winter Casual cotton-padded jacket",
    price: 499,
    rating: 4.5,
    reviews: 6890,
  ),
  Product(
    imagePath: "assets/TrendingScreen/2.png",
    title: "Mens Starry Shirt",
    description: "Mens Starry Sky Printed Shirt 100% Cotton Fabric",
    price: 399,
    rating: 4.2,
    reviews: 152344,
  ),
  Product(
    imagePath: "assets/TrendingScreen/3.png",
    title: "Black Dress",
    description: "Solid Black Dress for Women, Sexy Chain Shorts Ladi...",
    price: 2000,
    rating: 4.8,
    reviews: 523456,
  ),
  Product(
    imagePath: "assets/TrendingScreen/4.png",
    title: "Pink Embroidered Dress",
    description: "EARTHEN Rose Pink Embroidered Tiered Maxi Dress",
    price: 1900,
    rating: 4.6,
    reviews: 45678,
  ),
  Product(
    imagePath: "assets/TrendingScreen/1.png",
    title: "Black Winter Jacket",
    description: "Autumn And Winter Casual cotton-padded jacket",
    price: 499,
    rating: 4.5,
    reviews: 6890,
  ),
  Product(
    imagePath: "assets/TrendingScreen/2.png",
    title: "Mens Starry Shirt",
    description: "Mens Starry Sky Printed Shirt 100% Cotton Fabric",
    price: 399,
    rating: 4.2,
    reviews: 152344,
  ),
  Product(
    imagePath: "assets/TrendingScreen/3.png",
    title: "Black Dress",
    description: "Solid Black Dress for Women, Sexy Chain Shorts Ladi...",
    price: 2000,
    rating: 4.8,
    reviews: 523456,
  ),
  Product(
    imagePath: "assets/TrendingScreen/4.png",
    title: "Pink Embroidered Dress",
    description: "EARTHEN Rose Pink Embroidered Tiered Maxi Dress",
    price: 1900,
    rating: 4.6,
    reviews: 45678,
  ),
];
