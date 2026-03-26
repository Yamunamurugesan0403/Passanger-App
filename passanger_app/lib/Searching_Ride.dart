import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'DriverNotFound.dart';

class Searching extends StatefulWidget {
  const Searching({super.key});

  @override
  State<Searching> createState() => _SearchingState();
}

class _SearchingState extends State<Searching> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      final timerProvider = context.read<TimerProvider>();
      timerProvider.resetTimer();
      timerProvider.startTimer(() {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => Drivernotfound()),
        );
      });

    });
  }

  @override
  Widget build(BuildContext context) {
    final timer = context.watch<TimerProvider>();
    final bool timerFinished = timer.seconds == 0;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 22,
                    backgroundColor: Colors.white,
                    child: IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back, color: Colors.black87),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            Stack(
              alignment: Alignment.center,
              children: [
                // Outer grey track
                SizedBox(
                  width: 150,
                  height: 150,
                  child: CircularProgressIndicator(
                    value: timer.progress,
                    strokeWidth: 6,
                    backgroundColor: Colors.grey.shade300,
                    valueColor: const AlwaysStoppedAnimation<Color>(
                      Color(0xFFE8960C),
                    ),
                  ),
                ),

                Container(
                  width: 126,
                  height: 126,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.08),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                ),

                // Taxi icon
                const Icon(
                  Icons.local_taxi,
                  size: 52,
                  color: Color(0xFFE8960C),
                ),

                // Seconds text
                Positioned(
                  bottom: 18,
                  child: Text(
                    "${timer.seconds}s",
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFE8960C),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            const Text(
              "Searching Ride...",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: Colors.black87,
                letterSpacing: 0.4,
              ),
            ),

            const SizedBox(height: 6),

            const Text(
              "This may take a few seconds",
              style: TextStyle(
                fontSize: 13,
                color: Colors.grey,
              ),
            ),

            const Spacer(),
          ],
        ),
      ),

      bottomNavigationBar: Container(
        height: 120,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          boxShadow: const [
            BoxShadow(
              spreadRadius: 4,
              blurRadius: 10,
              color: Colors.black12,
              offset: Offset(0, -4),
            ),
          ],
        ),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: SizedBox(
              height: 56,
              width: double.infinity,
              child: ElevatedButton(
                onPressed: timerFinished
                    ? () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => Drivernotfound()),
                  );
                }
                    : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: timerFinished
                      ? const Color(0xFFE8960C)
                      : Colors.grey.shade300,
                  disabledBackgroundColor: Colors.grey.shade300,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  elevation: timerFinished ? 4 : 0,
                ),
                child: Text(
                  timerFinished ? "Book Mini" : "Book Mini (${timer.seconds}s)",
                  style: TextStyle(
                    color: timerFinished ? Colors.white : Colors.grey,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class TimerProvider extends ChangeNotifier {
  static const int maxSeconds = 30;

  int _seconds = maxSeconds;
  Timer? _timer;

  int get seconds => _seconds;
  double get progress => _seconds / maxSeconds;

  void startTimer(VoidCallback onComplete) {
    _timer?.cancel();
    _seconds = maxSeconds;

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_seconds > 0) {
        _seconds--;
        notifyListeners();
      } else {
        timer.cancel();
        onComplete();
      }
    });
  }

  void resetTimer() {
    _timer?.cancel();
    _seconds = maxSeconds;
    notifyListeners();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}