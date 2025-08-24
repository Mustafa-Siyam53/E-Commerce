import 'package:flutter/material.dart';
import 'package:portfolio_e_commerce_flutter/View/viewConstants.dart';

class ShippingScreen extends StatelessWidget {
  const ShippingScreen({super.key});

  static const Color accentColor = Color(0xFFF83758);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Shopping Bag'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Product Section
              _buildProductSection(),
              const SizedBox(height: 20),

              // Coupon Section
              _buildCouponSection(),
              const SizedBox(height: 20),

              // Order Payment Details
              _buildOrderPaymentDetails(),
              const SizedBox(height: 20),

              // Proceed to Payment Button
              _buildPaymentButton(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProductSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Image.asset('assets/TrendingScreen/1.png'),
          ),
          sizedBoxWidth20,
          Expanded(
            flex: 7,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Women's Casual Wear",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  "Checked Single-Breasted Blazer",
                  style: TextStyle(fontSize: 14),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Text(
                      "Size 42",
                      style: TextStyle(fontSize: 14, color: Colors.grey),
                    ),
                    const SizedBox(width: 20),
                    const Text(
                      "Qty 1",
                      style: TextStyle(fontSize: 14, color: Colors.grey),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                const Text(
                  "Delivery by 10 May 2000",
                  style: TextStyle(fontSize: 14, color: Colors.green),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCouponSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            "Apply Coupons",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          TextButton(
            onPressed: () {},
            child: const Text(
              "Select",
              style: TextStyle(color: accentColor),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOrderPaymentDetails() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Order Payment Details",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),

          // Order Amount
          _buildDetailRow("Order Amount", "₹ 7,000.00"),
          const SizedBox(height: 12),

          // Convenience Fee
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Row(
                children: [
                  Text("Convenience"),
                  SizedBox(width: 8),
                  Icon(Icons.info_outline, size: 16, color: accentColor),
                ],
              ),
              TextButton(
                onPressed: () {},
                child: const Text(
                  "Apply Coupon",
                  style: TextStyle(color: accentColor),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Delivery Fee
          _buildDetailRow("Delivery Fee", "Free"),
          const SizedBox(height: 12),

          const Divider(),
          const SizedBox(height: 12),

          // Order Total
          _buildDetailRow(
            "Order Total",
            "₹ 7,000.00",
            isBold: true,
            fontSize: 18,
          ),
          const SizedBox(height: 12),

          // EMI Available
          Row(
            children: [
              const Text(
                "EMI Available",
                style: TextStyle(color: accentColor),
              ),
              const SizedBox(width: 8),
              TextButton(
                onPressed: () {},
                child: const Text(
                  "Details",
                  style: TextStyle(color: accentColor, fontSize: 12),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String title, String value,
      {bool isBold = false, double fontSize = 14}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: fontSize,
            fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: fontSize,
            fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ],
    );
  }

  Widget _buildPaymentButton() {
    return Row(
      children: [
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              '₹ 7,000.00',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
            ),
            TextButton(
              onPressed: () {},
              child: const Text(
                "View Details",
                style: TextStyle(
                  color: accentColor,
                ),
              ),
            ),
          ],
        ),
        Expanded(
          child: ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: accentColor,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: const Text(
              "Proceed to Payment",
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
