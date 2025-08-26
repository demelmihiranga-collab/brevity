// ignore_for_file: file_names, deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_application_1/Leaderboard.dart';
import 'package:flutter_application_1/Mainsubjects/Catholicism.dart';
import 'package:flutter_application_1/Mainsubjects/ModelPapers/CatholicismMP.dart';
import 'package:flutter_application_1/Mainsubjects/PastPapers/CatholicismPP.dart';
import 'package:flutter_application_1/Mainsubjects/Quizzes/CatholicismQu.dart';
import 'package:lottie/lottie.dart';

class Catholicismhub extends StatelessWidget {
  const Catholicismhub({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: const Color(0xFFFDFBFF),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Back Arrow
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back_ios),
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => Catholicism(),
                          ),
                        );
                      },
                    ),
                  ],
                ),

                // Top Image
                SizedBox(
                  height: 300,
                  child: Lottie.network(
                    'https://lottie.host/fd4caf27-4ee6-4f2e-b917-7ccebf88c244/PloHbasKLJ.json',
                    fit: BoxFit.contain,
                  ),
                ),

                const SizedBox(height: 20),

                // Buttons
                ModernMaterialButton(
                  icon: Icons.calendar_month,
                  label: 'Past Papers',
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Catholicismpp()),
                    );
                  },
                ),
                ModernMaterialButton(
                  icon: Icons.insert_drive_file_outlined,
                  label: 'Model Papers',
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Catholicismmp()),
                    );
                  },
                ),
                ModernMaterialButton(
                  icon: Icons.quiz_outlined,
                  label: 'Quizzes',
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Catholicismqu()),
                    );
                  },
                ),

                const SizedBox(height: 30),

                // Leaderboard - original look, now tappable
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF3E8FF),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Leaderboard',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 10),
                      InkWell(
                        borderRadius: BorderRadius.circular(16),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => LeaderboardPage(),
                            ),
                          );
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.1),
                                blurRadius: 6,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.emoji_events_outlined,
                                color: Color(0xFF9B51E0),
                              ),
                              const SizedBox(width: 12),
                              const Text(
                                'Leaders',
                                style: TextStyle(fontSize: 16),
                              ),
                              const Spacer(),
                              Container(
                                decoration: BoxDecoration(
                                  color: Color(0xFF9B51E0),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                padding: const EdgeInsets.all(6),
                                child: const Icon(
                                  Icons.arrow_forward_ios,
                                  size: 14,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ModernMaterialButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onPressed;

  const ModernMaterialButton({
    super.key,
    required this.icon,
    required this.label,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final List<Color> purpleGradient = [
      const Color(0xFFD5BFFF),
      const Color(0xFFBBA0F9),
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: LinearGradient(
              colors: purpleGradient,
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 6,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              Icon(icon, size: 24, color: Colors.black87),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  label,
                  style: const TextStyle(
                    fontSize: 18,
                    color: Colors.black87,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const Icon(
                Icons.arrow_forward_ios,
                color: Colors.black54,
                size: 16,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
