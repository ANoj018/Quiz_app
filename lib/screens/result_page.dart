import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:quiz_game/questionbank/question_bank.dart';
import 'package:quiz_game/screens/home_screen.dart';

class ResultPage extends StatefulWidget {
  const ResultPage({required this.score, super.key});
  final int score;

  @override
  State<ResultPage> createState() => _ResultPageState();
}

class _ResultPageState extends State<ResultPage> {
  late double percentage;

  @override
  void initState() {
    super.initState();
    percentage = (widget.score / allQuestions.length) * 100;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,

            children: [
              GestureDetector(
                onTap: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => HomeScreen()),
                    (route) => false,
                  );
                },
                child: Stack(
                  alignment: AlignmentGeometry.center,
                  children: [
                    Image.asset('assets/images/score_frame.png'),
                    Text(
                      '${percentage.toStringAsFixed(0)} %',
                      style: GoogleFonts.archivo(
                        fontSize: 24,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 35),
              Text(
                'Your Score',
                style: GoogleFonts.archivo(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                ),
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    widget.score.toString(),
                    style: GoogleFonts.archivo(fontSize: 24),
                  ),
                  Text(
                    '/20',
                    style: GoogleFonts.archivo(
                      fontSize: 24,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 15),
              Text(
                'Congratulations!',
                style: GoogleFonts.archivo(
                  fontWeight: FontWeight.w700,
                  fontSize: 26,
                  color: Color(0xfff1A0292),
                ),
              ),
              SizedBox(height: 24),
              Text(
                'Great job Lara! You have done well',
                style: GoogleFonts.archivo(
                  fontWeight: FontWeight.w400,
                  fontSize: 16,
                ),
              ),
              SizedBox(height: 24),
              Container(
                width: 110,
                height: 50,
                color: Color(0xfffF3F4F6),
                child: Row(
                  children: [
                    Icon(
                      Icons.diamond_outlined,
                      color: Color(0xfffF269BD),
                      size: 24,
                    ),
                    SizedBox(width: 15),
                    Text(
                      '200 points',
                      style: GoogleFonts.archivo(
                        fontWeight: FontWeight.w700,
                        fontSize: 12,
                        color: Color(0xfff1A0292),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
