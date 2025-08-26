// ignore_for_file: file_names, avoid_print, deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_application_1/Register%20and%20Login/Log%20in.dart';

class Forgotpassword extends StatelessWidget {
  const Forgotpassword({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Password Reset UI',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: const ResetPasswordScreen(),
    );
  }
}

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final TextEditingController _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _sendPasswordReset() {
    String email = _emailController.text;
    if (email.isNotEmpty && email.contains('@')) {
      // For demonstration, just show a SnackBar
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Password reset link requested for: $email'),
          duration: const Duration(seconds: 2),
        ),
      );
      print('Sending password reset for: $email');
      // In a real app, you'd navigate away or show a success screen
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter a valid email address.'),
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(
        0xFFFDFBFF,
      ), // Light background color from the image
      appBar: AppBar(
        backgroundColor:
            Colors.transparent, // Make app bar background transparent
        elevation: 0, // Remove shadow
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: Colors.black,
          ), // Back arrow icon
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => Login()),
            );
          },
        ),
        // ADD THIS LINE FOR THE TITLE
        title: const Text(
          'Reset Password',
          style: TextStyle(
            color: Colors.black, // Set title color
            fontWeight: FontWeight.bold, // Make it bold if desired
            fontSize: 20, // Adjust font size as needed
          ),
        ),
        centerTitle: false, // Center the title if you want
      ),
      // ... rest of your Scaffold body

      // The time, signal, and battery icons in the status bar are
      // handled by the operating system, not typically part of the AppBar widget itself.
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25.0),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start, // Align content to the start (left)
          children: [
            const SizedBox(height: 20), // Space below the app bar
            // Instruction Text
            const Text(
              'Please enter your email address to request a password reset',
              style: TextStyle(
                fontSize: 18,
                color: Color(0xFF333333), // Dark grey text color
                height: 1.5, // Line height for better readability
              ),
            ),

            const SizedBox(height: 30), // Space between text and input field
            // Email Input Field
            Container(
              decoration: BoxDecoration(
                color: Colors.white, // White background for the input field
                borderRadius: BorderRadius.circular(10), // Rounded corners
                border: Border.all(
                  color: const Color(0xFFE0E0E0),
                ), // Light grey border
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.1), // Subtle shadow
                    spreadRadius: 1,
                    blurRadius: 3,
                    offset: const Offset(0, 1), // Changes position of shadow
                  ),
                ],
              ),
              child: TextField(
                controller: _emailController,
                keyboardType:
                    TextInputType.emailAddress, // Optimized keyboard for email
                autocorrect: false, // Disable autocorrection for email
                textCapitalization:
                    TextCapitalization.none, // Disable autocapitalization
                decoration: const InputDecoration(
                  prefixIcon: Icon(
                    Icons.email_outlined,
                    color: Colors.grey,
                  ), // Email icon
                  hintText: 'abc@email.com', // Placeholder text
                  hintStyle: TextStyle(color: Colors.grey),
                  border: InputBorder.none, // Remove default TextField border
                  contentPadding: EdgeInsets.symmetric(
                    vertical: 15,
                  ), // Padding inside the input
                ),
                style: const TextStyle(
                  fontSize: 16,
                  color: Color(0xFF333333),
                ), // Input text style
              ),
            ),

            const SizedBox(height: 25), // Space between input and button
            // Send Button
            ElevatedButton(
              onPressed: _sendPasswordReset,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(
                  0xFF6A5ACD,
                ), // Purple shade for the button
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(
                    10,
                  ), // Rounded corners for button
                ),
                padding: const EdgeInsets.symmetric(vertical: 15),
                elevation: 3, // Shadow for the button
                minimumSize: const Size(
                  double.infinity,
                  50,
                ), // Make button full width and height
              ),
              child: const Row(
                mainAxisAlignment:
                    MainAxisAlignment.center, // Center content horizontally
                children: [
                  Text(
                    'SEND',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(width: 10), // Space between text and icon
                  Icon(
                    Icons.arrow_forward,
                    color: Colors.white,
                    size: 20,
                  ), // Arrow icon
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
