import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:quiz_game/questionbank/question_bank.dart';
import 'package:quiz_game/screens/result_page.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final totalSeconds = 30;
  int currentSeconds = 0;
  int score = 0;

  int currentQuestion = 1;
  final totalQuestion = 20;

  int questionModel = 0;

  Timer? _timer;

  // List<OptionsModel> options = [
  //   OptionsModel(label: 'a', answer: '6, 3and 4', color: Color(0xfffFDD6D9)),
  //   OptionsModel(label: 'b', answer: '1, 2 and 3 ', color: Color(0xfffD5D0EA)),
  //   OptionsModel(label: 'c', answer: '2, 4 and 6 ', color: Color(0xfffF0D0EF)),
  //   OptionsModel(label: 'd', answer: '1, 2 and 4', color: Color(0xfffFBF3DD)),
  // ];

  // List<String> label = ['a', 'b', 'c', 'd'];

  void startTimer() {
    _timer?.cancel();

    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (currentQuestion > allQuestions.length) {
        _timer?.cancel();
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => ResultPage(score: score)),
        );
        return;
      } else {
        if (currentSeconds < totalSeconds) {
          currentSeconds++;
        } else {
          currentSeconds = 0;
          if (currentQuestion >= allQuestions.length) {
            _timer?.cancel();
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => ResultPage(score: score)),
            );
            return;
          }
          currentQuestion++;
        }
        setState(() {});
      }
    });
  }

  Future changeQuestion() async {
    currentSeconds = 0;

    if (currentQuestion < allQuestions.length) {
      startTimer();
      currentQuestion++;
    } else {
      await Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => ResultPage(score: score)),
      );

      currentQuestion = 1;
      currentSeconds = 0;
    }

    setState(() {});
  }

  @override
  @override
  void initState() {
    startTimer();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Quiz App',
          style: GoogleFonts.archivo(fontWeight: FontWeight.w600, fontSize: 14),
        ),
        // centerTitle: false,
      ),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Column(
            children: [
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(
                  'Questions',
                  style: GoogleFonts.archivo(
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                  ),
                ),
                subtitle: Text(
                  '$currentQuestion/${allQuestions.length}',
                  style: GoogleFonts.archivo(
                    fontWeight: FontWeight.w600,
                    fontSize: 24,
                  ),
                ),
                trailing: Stack(
                  alignment: AlignmentGeometry.center,
                  children: [
                    CircularProgressIndicator(
                      value: currentSeconds / totalSeconds,
                      color: Color(0xfff1A00A3),
                      strokeCap: StrokeCap.round,
                      backgroundColor: Color(0xfffE2DFEF),
                      constraints: BoxConstraints(minWidth: 60, minHeight: 70),
                    ),
                    Text(
                      currentSeconds.toString(),
                      style: GoogleFonts.archivo(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Color(0xfff0F0000),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10),

              LinearProgressIndicator(value: currentQuestion / totalQuestion),
              SizedBox(height: 20),
              Container(
                padding: EdgeInsets.all(12),
                height: 100,
                width: 400,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Color(0xfffECB9EC), width: 1),
                  color: Color(0xfffFCDEF9),
                ),
                child: Text(
                  allQuestions[currentQuestion - 1].question,
                  style: TextStyle(
                    fontFamily: 'archivo',
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              SizedBox(height: 20),

              AnswerCard(
                label: 'a',
                onTap: () {
                  String correctAnswer =
                      allQuestions[currentQuestion - 1].correctAnswer;
                  String selectedAnswer =
                      allQuestions[currentQuestion - 1].options[0];
                  if (correctAnswer == selectedAnswer) {
                    score++;
                  }

                  changeQuestion();
                  // setState(() {});
                },
                backgroundcolor: Color(0xfffFDD6D9),
                child: Text(allQuestions[currentQuestion - 1].options[0]),
              ),
              SizedBox(height: 15),
              AnswerCard(
                label: 'b',
                onTap: () {
                  String correctAnswer =
                      allQuestions[currentQuestion - 1].correctAnswer;
                  String selectedAnswer =
                      allQuestions[currentQuestion - 1].options[1];
                  if (correctAnswer == selectedAnswer) {
                    score++;
                  }
                  changeQuestion();
                },
                backgroundcolor: Color(0xfffD5D0EA),
                child: Text(allQuestions[currentQuestion - 1].options[1]),
              ),
              SizedBox(height: 15),
              AnswerCard(
                label: 'c',
                onTap: () {
                  String correctAnswer =
                      allQuestions[currentQuestion - 1].correctAnswer;
                  String selectedAnswer =
                      allQuestions[currentQuestion - 1].options[2];
                  if (correctAnswer == selectedAnswer) {
                    score++;
                  }
                  changeQuestion();
                },
                backgroundcolor: Color(0xfffF0D0EF),
                child: Text(allQuestions[currentQuestion - 1].options[2]),
              ),
              SizedBox(height: 15),
              AnswerCard(
                label: 'd',
                onTap: () {
                  String correctAnswer =
                      allQuestions[currentQuestion - 1].correctAnswer;
                  String selectedAnswer =
                      allQuestions[currentQuestion - 1].options[3];
                  if (correctAnswer == selectedAnswer) {
                    score++;
                  }
                  changeQuestion();
                },
                backgroundcolor: Color(0xfffFBF3DD),
                child: Text(allQuestions[currentQuestion - 1].options[3]),
              ),
              SizedBox(height: 15),

              // Expanded(
              //   child: ListView.separated(
              //     itemCount: options.length,
              //     separatorBuilder: (context, index) => Container(height: 10),
              //     itemBuilder: (context, index) {
              //       return AnswerCard(
              //         label: options[index].label,
              //         child: Text(options[index].answer),
              //         backgroundcolor: options[index].color,
              //       );
              //     },
              //   ),
              // ),
            ],
          ),
        ),
      ),
    );
  }
}

class AnswerCard extends StatelessWidget {
  const AnswerCard({
    super.key,
    required this.label,
    required this.child,
    this.onTap,
    this.backgroundcolor,
  });

  final String label;
  final Widget child;
  final Color? backgroundcolor;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Color(0xfffF6F6F6),
          borderRadius: BorderRadius.circular(12),
          // border: Border.all(color: Color(0xfff806EDB)),
        ),
        padding: EdgeInsets.all(12),
        child: Row(
          children: [
            CircleAvatar(backgroundColor: backgroundcolor, child: Text(label)),
            SizedBox(width: 12),
            child,
          ],
        ),
      ),
    );
  }
}

//
// class OptionsModel {
//   const OptionsModel({
//     required this.label,
//     required this.answer,
//     this.color = Colors.purpleAccent,
//   });
//
//   final String label;
//   final String answer;
//   final Color color;
// }
