// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'package:flutter_application_1/Mainsubjects/FlashCards/ScienceFC.dart';
import 'package:flutter_application_1/Menu/NewFlashcards.dart';
import 'package:flutter_application_1/home.dart';

class FlashCardGenaration extends StatelessWidget {
  const FlashCardGenaration({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flash Cards',
      debugShowCheckedModeBanner: false,
      home: const FlashCardScreen(),
    );
  }
}

class FlashCardScreen extends StatelessWidget {
  const FlashCardScreen({super.key});

  final List<Map<String, dynamic>> flashDecks = const [
    {
      'title': 'Science',
      'subtitle': 'All Lessons',
      'image': 'lib/Images/Science.jpeg',
      'deck': 'FlashCard Deck 01',
      'color': Color(0xFFB2EBF2),
    },
    {
      'title': 'Mathematics',
      'subtitle': 'All Lessons',
      'image': 'lib/Images/Maths.jpeg',
      'deck': 'FlashCard Deck 01',
      'color': Color(0xFFD1C4E9),
    },
    {
      'title': 'History',
      'subtitle': 'All Lessons',
      'image': 'lib/Images/History.jpeg',
      'deck': 'FlashCard Deck 01',
      'color': Color(0xFFE1BEE7),
    },
    {
      'title': 'Commerce',
      'subtitle': 'All Lessons',
      'image': 'lib/Images/Commerce.jpeg',
      'deck': 'FlashCard Deck 01',
      'color': Color(0xFFB2EBF2),
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF4F2F9),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => Home()),
          ),
        ),
        title: const Text(
          'Flash Card Genaration',
          style: TextStyle(color: Colors.black),
        ),
        actions: const [Icon(Icons.more_vert, color: Colors.black)],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Create new deck button
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Newflashcards()),
                );
              },
              child: Stack(
                alignment: Alignment.topCenter,
                children: [
                  Container(
                    width: double.infinity,
                    margin: const EdgeInsets.only(top: 18),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      gradient: const LinearGradient(
                        colors: [Color(0xFF9379F8), Color(0xFF7AD1FF)],
                      ),
                    ),
                    child: const Center(
                      child: Text(
                        'Create a new Deck',
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            /// Flashcard Decks
            Expanded(
              child: GridView.builder(
                itemCount: flashDecks.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 14,
                  crossAxisSpacing: 14,
                  childAspectRatio: 0.7, // Smaller cards
                ),
                itemBuilder: (context, index) {
                  final deck = flashDecks[index];
                  return Container(
                    decoration: BoxDecoration(
                      color: deck['color'],
                      borderRadius: BorderRadius.circular(20),
                    ),
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      children: [
                        Container(
                          height: 100,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            image: DecorationImage(
                              image: AssetImage(deck['image']),
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          deck['title'],
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 22,
                          ),
                        ),
                        Text(
                          deck['subtitle'],
                          style: const TextStyle(fontSize: 12),
                        ),
                        const SizedBox(height: 8),

                        /// Customize Button
                        ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => Sciencefc(),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 18,
                              vertical: 6,
                            ),
                            backgroundColor: const Color(0xFF9379F8),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                          child: const Text(
                            'Customize',
                            style: TextStyle(color: Colors.white, fontSize: 15),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          deck['deck'],
                          style: const TextStyle(fontSize: 12),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
