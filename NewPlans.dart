// ignore_for_file: file_names, deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_application_1/Menu/StudyPlans.dart';

class Newplans extends StatelessWidget {
  const Newplans({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const StudyPlanScreen(),
    );
  }
}

class StudyPlanScreen extends StatefulWidget {
  const StudyPlanScreen({super.key});

  @override
  State<StudyPlanScreen> createState() => _StudyPlanScreenState();
}

class _StudyPlanScreenState extends State<StudyPlanScreen> {
  final TextEditingController subjectController = TextEditingController();
  final TextEditingController timeController = TextEditingController();
  final TextEditingController gradeController = TextEditingController();
  final TextEditingController dayController = TextEditingController();

  final List<Map<String, dynamic>> plans = [
    {
      'subject': 'Commerce',
      'time': '11.00 - 12.30 P.M',
      'day': 'Every Tuesday & Friday',
      'progress': 0.35,
      'icon': 'lib/Images/Commerce.jpeg',
      'color': Colors.deepPurple[100],
    },
    {
      'subject': 'ART',
      'time': '10.30 - 12.00 A.M',
      'day': 'Every Monday',
      'progress': 0.9,
      'icon': 'lib/Images/Art.jpeg',
      'color': Colors.lightBlue[200],
    },
  ];

  Widget buildInputField(
    String hint,
    IconData icon,
    TextEditingController controller,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Material(
        elevation: 4,
        shadowColor: Colors.grey.withOpacity(0.2),
        borderRadius: BorderRadius.circular(15),
        child: TextField(
          controller: controller,
          decoration: InputDecoration(
            prefixIcon: Icon(icon, color: Colors.grey),
            hintText: hint,
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(
              vertical: 16,
              horizontal: 12,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      ),
    );
  }

  Widget buildPlanCard(Map<String, dynamic> plan) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: plan['color'],
        borderRadius: BorderRadius.circular(25),
      ),
      child: Row(
        children: [
          // Subject Icon
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: Colors.white,
              image: DecorationImage(
                image: AssetImage(plan['icon']),
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(width: 15),
          // Text and Progress
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  plan['subject'],
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(plan['time'], style: const TextStyle(fontSize: 14)),
                const SizedBox(height: 8),
                LinearProgressIndicator(
                  value: plan['progress'],
                  backgroundColor: Colors.white,
                  color: Colors.purple,
                ),
                const SizedBox(height: 4),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(plan['day'], style: const TextStyle(fontSize: 12)),
                    const Icon(Icons.notifications, size: 18),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void addPlan() {
    if (subjectController.text.isNotEmpty &&
        timeController.text.isNotEmpty &&
        gradeController.text.isNotEmpty &&
        dayController.text.isNotEmpty) {
      setState(() {
        plans.add({
          'subject': subjectController.text,
          'time': timeController.text,
          'day': dayController.text,
          'progress': 0.0,
          'icon': 'assets/placeholder.png', // Placeholder for new entries
          'color': Colors.purple[100],
        });
        subjectController.clear();
        timeController.clear();
        gradeController.clear();
        dayController.clear();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Default white background
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text('Study Plans', style: TextStyle(color: Colors.black)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => StudyPlans()),
            );
          },
        ),
        actions: const [Icon(Icons.more_vert, color: Colors.black)],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: SingleChildScrollView(
          child: Column(
            children: [
              const Align(
                alignment: Alignment.centerLeft,
                child: Padding(
                  padding: EdgeInsets.only(bottom: 12, top: 8),
                  child: Text(
                    'Create a New Plan',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              buildInputField("Subject Name", Icons.book, subjectController),
              buildInputField("Time", Icons.access_time, timeController),
              buildInputField("Grade", Icons.grade, gradeController),
              buildInputField("Day", Icons.calendar_today, dayController),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: addPlan,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF9379F8),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 60,
                    vertical: 20,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                child: const Text(
                  "Create the Plan",
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
              ),
              const SizedBox(height: 20),
              ...plans.map(buildPlanCard),
            ],
          ),
        ),
      ),
    );
  }
}
