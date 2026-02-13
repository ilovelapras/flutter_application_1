import 'package:flutter/material.dart';
import 'status_page.dart';

class PaymentPage extends StatelessWidget {
  const PaymentPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Select Payment Method"),
        backgroundColor: Colors.lightBlue,
        foregroundColor: Colors.white,
      ),
      // Use a Stack to place the button in the bottom right corner
      body: Stack(
        children: [
          // 1. The Main Content (Payment Options)
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Row(
                children: [
                  Expanded(
                    child: _buildPaymentOption(
                      context,
                      title: "DBS PayLah/\nPaynow",
                      icon: Icons.qr_code_scanner,
                      onTap: () => _showProcessing(context, "PayNow"),
                    ),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: _buildPaymentOption(
                      context,
                      title: "Machine/Dryer\nCredits",
                      icon: Icons.account_balance_wallet,
                      onTap: () => _showProcessing(context, "Credits"),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // 2. The Fixed "Done" Button at Bottom Right
          Positioned(
            bottom: 30, // Distance from bottom
            right: 20, // Distance from right
            child: SizedBox(
              width: 150, // Fixed width for a bottom-right look
              height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.lightBlue,
                  foregroundColor: Colors.white,
                  elevation: 5,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(
                      30,
                    ), // Rounded pill shape
                  ),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const StatusPage()),
                  );
                },
                child: const Text(
                  "Done",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentOption(
    BuildContext context, {
    required String title,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return AspectRatio(
      aspectRatio: 1,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          decoration: BoxDecoration(
            border: Border.all(color: Colors.lightBlue.shade100, width: 2),
            borderRadius: BorderRadius.circular(20),
            color: Colors.white,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 50, color: Colors.lightBlue),
              const SizedBox(height: 15),
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showProcessing(BuildContext context, String method) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text("Processing $method Payment...")));
  }
}
