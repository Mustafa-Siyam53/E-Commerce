import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Checkout"),
        centerTitle: true,
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          // 👈 enables scrolling
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Avatar
                Center(
                  child: Stack(
                    children: [
                      const CircleAvatar(
                        radius: 50,
                        backgroundImage:
                            AssetImage("assets/SplashScreen/logo.png"),
                      ),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: CircleAvatar(
                          backgroundColor: Colors.white,
                          radius: 18,
                          child: const Icon(Icons.edit, color: Colors.blue),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // Section: Personal Details
                const Text("Personal Details",
                    style:
                        TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 10),
                _buildTextField("Email Address", "aashifa@gmail.com"),
                const SizedBox(height: 10),
                _buildTextField("Password", "**********", obscure: true),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {},
                    child: const Text("Change Password",
                        style: TextStyle(color: Colors.red)),
                  ),
                ),

                const Divider(height: 40),

                // Section: Business Address
                const Text("Business Address Details",
                    style:
                        TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 10),
                _buildTextField("Pincode", "450116"),
                const SizedBox(height: 10),
                _buildTextField("Address", "216 St Paul's Rd,"),
                const SizedBox(height: 10),
                _buildTextField("City", "London"),
                const SizedBox(height: 10),
                _buildTextField("State", "N1 2LL,"),
                const SizedBox(height: 10),
                _buildTextField("Country", "United Kingdom"),

                const Divider(height: 40),

                // Section: Bank Account
                const Text("Bank Account Details",
                    style:
                        TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 10),
                _buildTextField("Bank Account Number", "204356XXXXXX"),
                const SizedBox(height: 10),
                _buildTextField("Account Holder's Name", "Abhiraj Sisodiya"),
                const SizedBox(height: 10),
                _buildTextField("IFSC Code", "SBIN00428"),

                const SizedBox(height: 30),

                // Save Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.pink,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8)),
                    ),
                    onPressed: () {},
                    child: const Text("Save",
                        style: TextStyle(fontSize: 16, color: Colors.white)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Reusable input field
  Widget _buildTextField(String label, String value, {bool obscure = false}) {
    return TextField(
      obscureText: obscure,
      decoration: InputDecoration(
        labelText: label,
        hintText: value,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }
}
