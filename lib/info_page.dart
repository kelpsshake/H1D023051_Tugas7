import 'package:flutter/material.dart';

class InfoPage extends StatelessWidget {
  const InfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF5C8),
      appBar: AppBar(
        title: const Text("Information"),
        backgroundColor: const Color(0xFFFFD66E),
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          infoCard("About This App",
              "This is a simple Flutter project inspired by By.U design."),
          infoCard("Version", "1.0.0"),
          infoCard("Developer", "Your Name Here"),
          infoCard("Contact", "email@example.com"),
        ],
      ),
    );
  }

  Widget infoCard(String title, String desc) {
    return Container(
      padding: const EdgeInsets.all(20),
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            offset: Offset(0, 4),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              )),
          const SizedBox(height: 6),
          Text(desc, style: const TextStyle(color: Colors.black54)),
        ],
      ),
    );
  }
}
