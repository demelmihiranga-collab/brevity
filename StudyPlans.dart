// ignore_for_file: file_names, deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_application_1/Menu/NewPlans.dart';
import 'package:flutter_application_1/home.dart';

class Studyplans extends StatelessWidget {
  const Studyplans({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Study Plans',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: StudyPlans(),
    );
  }
}

class StudyPlans extends StatelessWidget {
  const StudyPlans({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => Home()),
            );
          },
        ),
        title: Text('Study Plans'),
        actions: [
          IconButton(
            icon: Icon(Icons.more_vert),
            onPressed: () {
              // Handle more options button press
            },
          ),
        ],
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0, // Remove shadow
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Study Plans',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 20),
                StudyPlanCard(
                  subject: 'Mathematics',
                  time: '11.00-12.30 P.M',
                  grade: 'Grade 10',
                  percentage: 40,
                  schedule: 'Every Monday & Tuesday',
                  iconPath:
                      'lib/Images/Maths.jpeg', // You'll need to add this asset
                  cardColor: Color(0xFFB2EBF2),

                  progressColor: Colors.deepPurple,
                ),
                SizedBox(height: 15),
                StudyPlanCard(
                  subject: 'Science',
                  time: '7.00-9.00 A.M',
                  grade: 'Grade 10',
                  percentage: 30,
                  schedule: 'Every Saturday',
                  iconPath:
                      'lib/Images/Science.jpeg', // You'll need to add this asset
                  cardColor: Color(0xFFD1C4E9),
                  // Light greenish background
                  progressColor: Colors.deepPurple, // Green progress bar
                ),
                SizedBox(height: 15),
                StudyPlanCard(
                  subject: 'History',
                  time: '1.00-3.30 P.M',
                  grade: 'Grade 10',
                  percentage: 75,
                  schedule: 'Every Sunday',
                  iconPath:
                      'lib/Images/History.jpeg', // You'll need to add this asset
                  cardColor: Color(0xFFB2EBF2), // Light yellowish background
                  progressColor: Colors.deepPurple, // Orange progress bar
                ),
                SizedBox(height: 100), // Space for the floating button
              ],
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 20.0),
              child: Container(
                width:
                    MediaQuery.of(context).size.width *
                    0.9, // Adjust width as needed
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.purpleAccent,
                      Color(0xFF9C27B0),
                    ], // Purple gradient
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      spreadRadius: 2,
                      blurRadius: 5,
                      offset: Offset(0, 3), // changes position of shadow
                    ),
                  ],
                ),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Newplans()),
                      );
                    },
                    borderRadius: BorderRadius.circular(30),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 15.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.add, color: Colors.white, size: 30),
                          SizedBox(width: 10),
                          Text(
                            'Create a New Plan',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class StudyPlanCard extends StatelessWidget {
  final String subject;
  final String time;
  final String grade;
  final int percentage;
  final String schedule;
  final String iconPath;
  final Color cardColor;
  final Color progressColor;

  const StudyPlanCard({
    super.key,
    required this.subject,
    required this.time,
    required this.grade,
    required this.percentage,
    required this.schedule,
    required this.iconPath,
    required this.cardColor,
    required this.progressColor,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 1, // No shadow for the card itself, as the design seems flat
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      color: cardColor,
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor:
                      Colors.white, // White background for the icon circle
                  child: Image.asset(iconPath, width: 40, height: 40),
                ),
                Text(
                  grade,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black54,
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),
            Text(
              subject,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 5),
            Text(time, style: TextStyle(fontSize: 16, color: Colors.black87)),
            SizedBox(height: 15),
            LinearProgressIndicator(
              value: percentage / 100,
              backgroundColor: Colors.grey[300],
              valueColor: AlwaysStoppedAnimation<Color>(progressColor),
              borderRadius: BorderRadius.circular(
                10,
              ), // Rounded corners for progress bar
              minHeight: 8,
            ),
            SizedBox(height: 5),
            Align(
              alignment: Alignment.centerRight,
              child: Text(
                '$percentage%',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.black54,
                ),
              ),
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  schedule,
                  style: TextStyle(fontSize: 15, color: Colors.black87),
                ),
                Icon(Icons.notifications_active, size: 20), // Bell icon
              ],
            ),
          ],
        ),
      ),
    );
  }
}
