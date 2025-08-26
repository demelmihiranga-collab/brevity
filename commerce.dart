// ignore_for_file: deprecated_member_use, file_names, camel_case_types

import 'package:flutter/material.dart';
import 'package:flutter_application_1/Bucketsubjects/Hubs/Commercehub.dart';
import 'package:flutter_application_1/scanner.dart';

class commerce extends StatelessWidget {
  const commerce({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Commerce Lessons',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: const MathematicsLessonsScreen(),
    );
  }
}

class MathematicsLessonsScreen extends StatelessWidget {
  const MathematicsLessonsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 4, // ✅ Added subtle shadow under AppBar
        backgroundColor: Colors.white, // Optional: White background
        title: const Text(
          "Commerce",
          style: TextStyle(
            fontWeight: FontWeight.bold, // ✅ Bold title text
            fontSize: 22,
            color: Colors.black,
          ),
        ),
        iconTheme: const IconThemeData(
          color: Colors.black,
        ), // Make back icon black
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => Scanner()),
            ); // Back navigation
          },
        ),
      ),

      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16.0),
              itemCount: 25, // Generates 25 boxes
              itemBuilder: (context, index) {
                return LessonCard(
                  lessonNumber: index + 1,
                  completedLessons: index + 1,
                  totalLessons: 25,
                  onTap: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => Commercehub()),
                    ); // Bac
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class LessonCard extends StatelessWidget {
  final int lessonNumber;
  final int completedLessons;
  final int totalLessons;
  final VoidCallback onTap;

  const LessonCard({
    super.key,
    required this.lessonNumber,
    required this.completedLessons,
    required this.totalLessons,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(15.0),
      child: Container(
        margin: const EdgeInsets.only(bottom: 16.0),
        padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 20.0),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15.0),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.2),
              spreadRadius: 2,
              blurRadius: 5,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 60,
              height: 60,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(10.0),
                border: Border.all(color: Colors.grey.shade400, width: 1),
              ),
              child: Text(
                lessonNumber.toString(),
                style: TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey[700],
                  fontFamily: 'RobotoSlab',
                ),
              ),
            ),
            const SizedBox(width: 20.0),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Lesson ${lessonNumber.toString().padLeft(2, '0')} -',
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.black87,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const Text(
                    'Commerce',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '$completedLessons/$totalLessons Lessons',
                    style: TextStyle(fontSize: 13, color: Colors.grey[600]),
                  ),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios, color: Colors.black, size: 20),
          ],
        ),
      ),
    );
  }
}
