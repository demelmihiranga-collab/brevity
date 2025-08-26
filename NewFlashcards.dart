// ignore_for_file: unused_local_variable, file_names, deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_application_1/Menu/FlashCard%20Genaration.dart';

class Newflashcards extends StatelessWidget {
  const Newflashcards({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: const CreateDeckScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class CreateDeckScreen extends StatefulWidget {
  const CreateDeckScreen({super.key});

  @override
  State<CreateDeckScreen> createState() => _CreateDeckScreenState();
}

class _CreateDeckScreenState extends State<CreateDeckScreen> {
  final TextEditingController subjectController = TextEditingController();
  final TextEditingController lessonController = TextEditingController();
  final TextEditingController deckNameController = TextEditingController();
  final TextEditingController additionalInfoController =
      TextEditingController();

  Widget buildInputField(
    String hint,
    IconData icon,
    TextEditingController controller,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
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
            contentPadding: const EdgeInsets.all(16),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      ),
    );
  }

  void createDeck() {
    String subject = subjectController.text;
    String lesson = lessonController.text;
    String deckName = deckNameController.text;
    String additionalInfo = additionalInfoController.text;

    // You can now process this data or navigate away
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Deck "$deckName" created!')));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF4F2F9),

      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => FlashCardGenaration()),
          ),
        ),
        title: const Text(
          'Flash Card Genaration',
          style: TextStyle(color: Colors.black),
        ),
        actions: const [Icon(Icons.more_vert, color: Colors.black)],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Column(
          children: [
            const Text(
              'Create a Deck',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            buildInputField('Subject Name', Icons.book, subjectController),
            buildInputField('Lesson No', Icons.numbers, lessonController),
            buildInputField(
              'Deck Name',
              Icons.dashboard_customize,
              deckNameController,
            ),
            buildInputField(
              'Additional Info',
              Icons.info_outline,
              additionalInfoController,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: createDeck,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 14,
                ),
                backgroundColor: const Color(0xFF9379F8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              child: const Text(
                'Create the Deck',
                style: TextStyle(fontSize: 16, color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
