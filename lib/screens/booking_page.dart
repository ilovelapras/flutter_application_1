import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'payment_page.dart'; // Make sure to import your new payment page

class BookingPage extends StatelessWidget {
  final String machineName;
  final bool isAvailable;
  final int secondsLeft;

  // Placeholder user info variables
  final String userId = "1001234";
  final String userName = "Sum Ting Wong";

  const BookingPage({
    super.key,
    required this.machineName,
    required this.isAvailable,
    required this.secondsLeft,
  });

  @override
  Widget build(BuildContext context) {
    // Logic for times
    DateTime startTime = DateTime.now();
    
    // If machine is busy, booking starts after the current timer ends
    if (!isAvailable) {
      startTime = startTime.add(Duration(seconds: secondsLeft));
    }
    
    // The booking is always 50 minutes long
    DateTime endTime = startTime.add(const Duration(minutes: 50));

    String formattedStart = DateFormat.jm().format(startTime);
    String formattedEnd = DateFormat.jm().format(endTime);

    return Scaffold(
      appBar: AppBar(
        title: Text("Book $machineName"),
        backgroundColor: Colors.lightBlue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Confirm Selection",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: Colors.lightBlue.shade100, width: 2),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.receipt_long, color: Colors.lightBlue),
                      SizedBox(width: 10),
                      Text(
                        "Booking Ticket", 
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)
                      ),
                    ],
                  ),
                  const Divider(height: 30),
                  
                  const Text("USER ID", style: TextStyle(color: Colors.grey, fontSize: 11, fontWeight: FontWeight.bold)),
                  Text(userId, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
                  const SizedBox(height: 15),
                  
                  const Text("NAME", style: TextStyle(color: Colors.grey, fontSize: 11, fontWeight: FontWeight.bold)),
                  Text(userName, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
                  const SizedBox(height: 15),
                  
                  const Text("MACHINE", style: TextStyle(color: Colors.grey, fontSize: 11, fontWeight: FontWeight.bold)),
                  Text(machineName, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
                  const SizedBox(height: 15),
                  
                  const Text("TIME SLOT (50 MIN)", style: TextStyle(color: Colors.grey, fontSize: 11, fontWeight: FontWeight.bold)),
                  Text(
                    "$formattedStart - $formattedEnd",
                    style: const TextStyle(
                      fontSize: 18, 
                      fontWeight: FontWeight.bold, 
                      color: Colors.lightBlue
                    ),
                  ),
                ],
              ),
            ),
            
            const Spacer(),
            
            // Fixed Bottom Right "Pay" Button
            Align(
              alignment: Alignment.bottomRight,
              child: FloatingActionButton.extended(
                backgroundColor: Colors.lightBlue,
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const PaymentPage()),
                  );
                },
                label: const Text("Pay", style: TextStyle(color: Colors.white)),
                icon: const Icon(Icons.payment, color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}