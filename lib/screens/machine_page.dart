import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'booking_page.dart';

class MachinePage extends StatelessWidget {
  const MachinePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Laundry Room Layout",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.lightBlue,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Washers",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            _buildGrid(5, "Washer"),

            const SizedBox(height: 30),
            const Text(
              "Dryers",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            _buildGrid(3, "Dryer"),
          ],
        ),
      ),
    );
  }

  Widget _buildGrid(int count, String type) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3, // 3 squares per row
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemCount: count,
      itemBuilder: (context, index) {
        return MachineGridItem(name: "$type ${index + 1}");
      },
    );
  }
}

class MachineGridItem extends StatefulWidget {
  final String name;
  const MachineGridItem({super.key, required this.name});

  @override
  State<MachineGridItem> createState() => _MachineGridItemState();
}

class _MachineGridItemState extends State<MachineGridItem> {
  late bool isAvailable;
  late int timeLeft;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    // For the prototype, we randomize status on creation
    isAvailable = Random().nextBool();
    // If busy, set a random time between 5 and 20 minutes (in seconds)
    timeLeft = isAvailable ? 0 : (5 + Random().nextInt(15)) * 60;

    if (!isAvailable) {
      startCountdown();
    }
  }

  void startCountdown() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (timeLeft > 0) {
        setState(() {
          timeLeft--;
        });
      } else {
        setState(() {
          isAvailable = true;
          _timer?.cancel();
        });
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel(); // Important to prevent memory leaks
    super.dispose();
  }

  String formatTime(int seconds) {
    int mins = seconds ~/ 60;
    int secs = seconds % 60;
    return "$mins:${secs.toString().padLeft(2, '0')}";
  }

  @override
  Widget build(BuildContext context) {
    final Color themeColor = isAvailable ? Colors.green : Colors.red;

    return GestureDetector(
      onTap: () {
        // Navigate to booking page regardless of status
        // The booking page will handle the "Start Time" logic
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => BookingPage(
              machineName: widget.name,
              isAvailable: isAvailable,
              secondsLeft: timeLeft,
            ),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: themeColor.withOpacity(0.05),
          border: Border.all(color: themeColor, width: 2),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              widget.name.contains("Washer")
                  ? Icons.local_laundry_service
                  : Icons.wb_sunny_outlined,
              color: themeColor,
              size: 30,
            ),
            const SizedBox(height: 8),
            Text(
              widget.name,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: themeColor,
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                isAvailable ? "AVAILABLE" : formatTime(timeLeft),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
