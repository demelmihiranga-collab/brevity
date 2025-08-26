// ignore_for_file: file_names

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/Mainsubjects/Hubs/Catholicismhub.dart';
import 'package:lottie/lottie.dart';

class Catholicismqu extends StatefulWidget {
  const Catholicismqu({super.key});

  @override
  State<Catholicismqu> createState() => _QuizPageState();
}

class Question {
  final String question;
  final List<String> options;
  final int correctIndex;

  Question(this.question, this.options, this.correctIndex);
}

class _QuizPageState extends State<Catholicismqu>
    with TickerProviderStateMixin {
  final List<Question> _questions = [
    Question("How many sections is the bible divided into?", [
      "3",
      "2",
      "1",
      "4",
    ], 1),
    Question("Why do we profess the Church to be unique?", [
      "Born by one baptism and constituted into one body and the same hope.",
      "HT has only one God and professes one faith.",
      "Sentences A and B are both true.",
      "HT has only one Lord, one Lady, one St. Joseph.",
    ], 2),
    Question("Why is the church holy?", [
      " HT is derived from TC as the Holy One and sanctified by Christ.",
      "Animated by the Holy Spirit and bearing the fruit of sanctification.",
      "HT has aspects that help us to be holy (the word of the Lord, the Sacraments, the liturgy,...)",
      "All 3 of the above sentences are true.",
    ], 1),
    Question("WWho is considered the first Pope of the Catholic Church?", [
      "Pope Francis",
      "St. Peter",
      "Pope Benedict XVI",
      "Pope John Paul II",
    ], 2),
    Question("Who is considered the Mother of Jesus in the Catholic faith?", [
      " Mary Magdalene",
      "Elizabeth",
      "Virgin Mary",
      "Lady of Guadalupe",
    ], 2),
  ];

  int _currentIndex = 0;
  int _selectedIndex = -1;
  bool _answered = false;
  int _score = 0;
  int _timer = 15;
  late Timer _countdown;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _timer = 15;
    _countdown = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_timer == 0) {
        timer.cancel();
        _checkAnswer(-1);
      } else {
        setState(() {
          _timer--;
        });
      }
    });
  }

  void _checkAnswer(int selected) {
    if (_answered) return;
    _countdown.cancel();

    setState(() {
      _selectedIndex = selected;
      _answered = true;
      if (selected == _questions[_currentIndex].correctIndex) {
        _score += 10;
      }
    });

    Future.delayed(const Duration(seconds: 2), () {
      if (_currentIndex < _questions.length - 1) {
        setState(() {
          _currentIndex++;
          _answered = false;
          _selectedIndex = -1;
        });
        _startTimer();
      } else {
        _showResultDialog();
      }
    });
  }

  void _showResultDialog() {
    showGeneralDialog(
      context: context,
      barrierDismissible: false,
      barrierLabel: "",
      pageBuilder: (_, __, ___) => const SizedBox.shrink(),
      transitionBuilder: (context, animation, _, __) {
        final curved = CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutBack,
        );
        return FadeTransition(
          opacity: animation,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0, 0.2),
              end: Offset.zero,
            ).animate(curved),
            child: ScaleTransition(
              scale: Tween<double>(begin: 0.9, end: 1.0).animate(curved),
              child: AlertDialog(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                title: Row(
                  children: const [
                    Icon(Icons.emoji_events, color: Colors.amber, size: 30),
                    SizedBox(width: 10),
                    Text("Quiz Completed!"),
                  ],
                ),
                content: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Lottie.network(
                          'https://lottie.host/232d5b0e-9bc9-48bb-a27e-1ec55f687642/sp9yB8PWsh.json',
                          height: 120,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        "You scored $_score out of ${_questions.length * 10} points.",
                      ),
                      const SizedBox(height: 10),
                      LinearProgressIndicator(
                        value: _score / (_questions.length * 10),
                        minHeight: 8,
                        color: Colors.deepPurple,
                        backgroundColor: Colors.deepPurple.shade100,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        "${((_score / (_questions.length * 10)) * 100).toInt()}% Completed",
                      ),
                    ],
                  ),
                ),
                actions: [
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {
                      Navigator.of(context).pushAndRemoveUntil(
                        PageRouteBuilder(
                          pageBuilder: (context, animation, _) =>
                              const Catholicismhub(),
                          transitionDuration: const Duration(milliseconds: 700),
                          transitionsBuilder: (context, animation, _, child) {
                            final curved = CurvedAnimation(
                              parent: animation,
                              curve: Curves.bounceInOut,
                            );
                            return FadeTransition(
                              opacity: curved,
                              child: ScaleTransition(
                                scale: Tween<double>(
                                  begin: 0.9,
                                  end: 1.0,
                                ).animate(curved),
                                child: child,
                              ),
                            );
                          },
                        ),
                        (route) => false,
                      );
                    },
                    icon: const Icon(Icons.home),
                    label: const Text(
                      "Back",
                      style: TextStyle(color: Colors.deepPurpleAccent),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
      transitionDuration: const Duration(milliseconds: 600),
    );
  }

  Widget _buildTimer() {
    return Stack(
      alignment: Alignment.center,
      children: [
        SizedBox(
          height: 80,
          width: 80,
          child: CircularProgressIndicator(
            value: _timer / 15,
            strokeWidth: 6,
            backgroundColor: Colors.grey.shade200,
            valueColor: const AlwaysStoppedAnimation<Color>(Colors.deepPurple),
          ),
        ),
        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text("Time Left", style: TextStyle(fontSize: 12)),
            Text(
              "$_timer s",
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final question = _questions[_currentIndex];

    return Scaffold(
      backgroundColor: const Color(0xFFF2F1F7),
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: const Text("Quiz Time", style: TextStyle(color: Colors.white)),
        actions: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TweenAnimationBuilder(
              tween: IntTween(begin: 0, end: _score),
              duration: const Duration(milliseconds: 500),
              builder: (context, value, _) => Text(
                "Score: $value",
                style: const TextStyle(color: Colors.white),
              ),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildTimer(),
            const SizedBox(height: 24),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 600),
              switchInCurve: Curves.easeInOutBack,
              transitionBuilder: (child, animation) {
                return SlideTransition(
                  position: Tween<Offset>(
                    begin: const Offset(1, 0),
                    end: Offset.zero,
                  ).animate(animation),
                  child: FadeTransition(opacity: animation, child: child),
                );
              },
              child: Container(
                key: ValueKey(_currentIndex),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 10,
                      offset: Offset(2, 4),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Text(
                      question.question,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: Colors.deepPurple,
                      ),
                    ),
                    const SizedBox(height: 20),
                    ...List.generate(question.options.length, (index) {
                      final isCorrect = index == question.correctIndex;
                      final isSelected = index == _selectedIndex;
                      Color bgColor = Colors.white;
                      IconData? iconData;
                      Color? iconColor;

                      if (_answered) {
                        if (isCorrect) {
                          bgColor = Colors.green.shade100;
                          iconData = Icons.check_circle;
                          iconColor = Colors.green;
                        } else if (isSelected) {
                          bgColor = Colors.red.shade100;
                          iconData = Icons.cancel;
                          iconColor = Colors.red;
                        } else {
                          bgColor = Colors.grey.shade200;
                        }
                      }

                      return GestureDetector(
                        onTap: () => _checkAnswer(index),
                        child: Container(
                          margin: const EdgeInsets.symmetric(vertical: 8),
                          padding: const EdgeInsets.symmetric(
                            vertical: 12,
                            horizontal: 14,
                          ),
                          decoration: BoxDecoration(
                            color: bgColor,
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: Colors.deepPurple,
                              width: 1.2,
                            ),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  question.options[index],
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              if (_answered && iconData != null)
                                AnimatedScale(
                                  scale: 1,
                                  duration: const Duration(milliseconds: 500),
                                  curve: Curves.elasticOut,
                                  child: AnimatedOpacity(
                                    duration: const Duration(milliseconds: 500),
                                    opacity: 1,
                                    child: Icon(
                                      iconData,
                                      color: iconColor,
                                      size: 26,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      );
                    }),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _countdown.cancel();
    super.dispose();
  }
}
