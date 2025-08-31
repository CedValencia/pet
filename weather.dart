import 'package:flutter/material.dart';

void main() {
  runApp(const WeatherApp());
}

class WeatherApp extends StatelessWidget {
  static const String id = 'weather';
  const WeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const WeatherScreen(),
    );
  }
}

class WeatherScreen extends StatelessWidget {
  const WeatherScreen({super.key});

  final Color themeColor = const Color(0xFFFFB84D);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // ✅ Custom Bottom Bar with left & right icons
      bottomNavigationBar: BottomAppBar(
        color: themeColor,
        child: SizedBox(
          height: 65,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween, // 👈 pushes icons
            children: [
              IconButton(
                icon: const Icon(Icons.home, size: 40, color: Colors.white),
                onPressed: () {
                  // TODO: Add Home action
                },
              ),
              IconButton(
                icon: const Icon(Icons.settings, size: 40, color: Colors.white),
                onPressed: () {
                  // TODO: Add Settings action
                },
              ),
            ],
          ),
        ),
      ),

      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 20),

            // --- Top Row Weather Cards ---
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: const [
                WeatherCard(day: "M", temp: "67°", icon: Icons.cloud),
                WeatherCard(day: "T", temp: "76°", icon: Icons.thunderstorm),
                WeatherCard(day: "W", temp: "66°", icon: Icons.wb_sunny),
                WeatherCard(day: "TH", temp: "64°", icon: Icons.cloud),
              ],
            ),

            const SizedBox(height: 30),

            // --- Location ---
            Container(
              padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 16),
              decoration: BoxDecoration(
                color: themeColor,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text(
                "Capas, Tarlac",
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
            ),

            const SizedBox(height: 40),

            // --- Big Weather Icon + Temperature ---
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: themeColor,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Icon(Icons.wb_cloudy, size: 80, color: Colors.white),
            ),

            const SizedBox(height: 20),
            const Text(
              "66°",
              style: TextStyle(fontSize: 50, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),
            const Text(
              "Too hot to go out",
              style: TextStyle(color: Colors.grey, fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}

class WeatherCard extends StatelessWidget {
  final String day;
  final String temp;
  final IconData icon;

  const WeatherCard({
    super.key,
    required this.day,
    required this.temp,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 70,
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFFFB84D),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Icon(icon, size: 28, color: Colors.white),
          const SizedBox(height: 6),
          Text(temp, style: const TextStyle(color: Colors.white, fontSize: 16)),
          const SizedBox(height: 4),
          Text(day, style: const TextStyle(color: Colors.white, fontSize: 14)),
        ],
      ),
    );
  }
}
