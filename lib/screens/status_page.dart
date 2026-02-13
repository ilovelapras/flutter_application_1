import 'dart:async';
import 'package:flutter/material.dart';
import 'machine_page.dart';

enum MachineState { notReady, active, timesUp }

class StatusPage extends StatefulWidget {
  const StatusPage({super.key});

  @override
  State<StatusPage> createState() => _StatusPageState();
}

class _StatusPageState extends State<StatusPage> {
  MachineState currentState = MachineState.notReady;
  final String bookingTime = "9:00 PM - 9:50 PM";

  Timer? _timer;
  int _remainingSeconds = 0;
  int _totalSeconds = 50 * 60; // 50 minutes total

  double get _progress {
    if (currentState != MachineState.active) return 1.0;
    return _remainingSeconds / _totalSeconds;
  }

  void _startTimer(int seconds) {
    _timer?.cancel();

    setState(() {
      _totalSeconds = seconds;
      _remainingSeconds = seconds;
    });

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_remainingSeconds > 0) {
        setState(() {
          _remainingSeconds--;
        });
      } else {
        timer.cancel();
        setState(() {
          currentState = MachineState.timesUp;
        });
      }
    });
  }

  String _formatTime(int seconds) {
    final minutes = seconds ~/ 60;
    final secs = seconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
  }

  void _handleTap() {
    setState(() {
      if (currentState == MachineState.notReady) {
        currentState = MachineState.active;
        _startTimer(50 * 60);
      } else if (currentState == MachineState.active) {
        _timer?.cancel();
        currentState = MachineState.timesUp;
      } else {
        _timer?.cancel();
        currentState = MachineState.notReady;
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Color boxColor;
    String statusText;
    IconData statusIcon;

    switch (currentState) {
      case MachineState.notReady:
        boxColor = Colors.orange;
        statusText = "Not ready";
        statusIcon = Icons.hourglass_empty;
        break;
      case MachineState.active:
        boxColor = Colors.green;
        statusText = "Your time is now!";
        statusIcon = Icons.check_circle_outline;
        break;
      case MachineState.timesUp:
        boxColor = Colors.red;
        statusText = "Time's Up!";
        statusIcon = Icons.history;
        break;
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("Live Status"),
        backgroundColor: Colors.lightBlue,
        foregroundColor: Colors.white,
      ),
      body: Stack(
        children: [
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  "Tap circle to simulate progress",
                  style: TextStyle(color: Colors.grey, fontSize: 12),
                ),
                const SizedBox(height: 30),

                /// 🔵 Progress Ring + Circle
                SizedBox(
                  width: 230,
                  height: 230,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      /// Animated Circular Progress Ring
                      TweenAnimationBuilder<double>(
                        tween: Tween(begin: 0, end: _progress),
                        duration: const Duration(milliseconds: 500),
                        builder: (context, value, _) {
                          return SizedBox(
                            width: 230,
                            height: 230,
                            child: CircularProgressIndicator(
                              value: value,
                              strokeWidth: 10,
                              backgroundColor: Colors.grey.shade300,
                              valueColor: AlwaysStoppedAnimation<Color>(
                                currentState == MachineState.timesUp
                                    ? Colors.red
                                    : Colors.blue,
                              ),
                            ),
                          );
                        },
                      ),

                      /// 🔵 The Tap Circle
                      GestureDetector(
                        onTap: _handleTap,
                        child: SizedBox(
                          width: 200,
                          height: 200,
                          child: Container(
                            decoration: BoxDecoration(
                              color: boxColor,
                              shape: BoxShape.circle, // ✅ Changed here
                              boxShadow: [
                                BoxShadow(
                                  color: boxColor.withOpacity(0.3),
                                  blurRadius: 10,
                                  offset: const Offset(0, 5),
                                ),
                              ],
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(statusIcon,
                                    size: 50, color: Colors.white),
                                const SizedBox(height: 15),
                                Text(
                                  statusText,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                const Divider(
                                  color: Colors.white54,
                                  indent: 30,
                                  endIndent: 30,
                                ),
                                const SizedBox(height: 8),
                                currentState == MachineState.active
                                    ? Text(
                                        _formatTime(_remainingSeconds),
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 24,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      )
                                    : Text(
                                        bookingTime,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 12,
                                        ),
                                      ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          Positioned(
            bottom: 30,
            right: 20,
            child: SizedBox(
              width: 120,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.lightBlue,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const MachinePage(),
                    ),
                  );
                },
                child: const Text("Done"),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

