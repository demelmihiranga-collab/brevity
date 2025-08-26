// ignore_for_file: deprecated_member_use, file_names

import 'package:flutter/material.dart';

class Englishlitpp extends StatelessWidget {
  const Englishlitpp({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> papers = [
      {'year': '2016', 'subject': 'English Literature'},
      {'year': '2017', 'subject': 'English Literature'},
      {'year': '2018', 'subject': 'English Literature'},
      {'year': '2019', 'subject': 'English Literature'},
      {'year': '2020', 'subject': 'English Literature'},
      {'year': '2021', 'subject': 'English Literature'},
      {'year': '2022', 'subject': 'English Literature'},
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF5F4FB),
      appBar: AppBar(
        title: const Text(
          'Past Papers',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),

        backgroundColor: const Color.fromARGB(255, 252, 252, 253),
        elevation: 4,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: papers.length,
        itemBuilder: (context, index) {
          final paper = papers[index];
          return Container(
            margin: const EdgeInsets.only(bottom: 16),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              boxShadow: [
                BoxShadow(
                  color: Colors.deepPurple.withOpacity(0.15),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              children: [
                // Left icon section
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: const Color(0xFFB18AFF),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Icon(Icons.description, size: 26, color: Colors.white),
                      SizedBox(height: 4),
                      Text(
                        'PAST\nPAPERS',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),

                // Middle Text Section
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${paper['year']} - O/L Past Paper',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: const [
                          SizedBox(width: 4),
                          Text(
                            'English Literature',
                            style: TextStyle(fontSize: 15),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                // Right Download Button
                ElevatedButton.icon(
                  onPressed: () {
                    // Download logic (if any)
                  },
                  icon: const Icon(Icons.download, size: 16),
                  label: const Text('Download'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFB18AFF),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 10,
                    ),
                    textStyle: const TextStyle(fontSize: 13),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
