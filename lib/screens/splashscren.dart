import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:quiz_game/screens/home_screen.dart';

class Splashscreen extends StatefulWidget {
  const Splashscreen({super.key});

  @override
  State<Splashscreen> createState() => _SplashscreenState();
}

class _SplashscreenState extends State<Splashscreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Stack(
              alignment: AlignmentGeometry.center,
              children: [
                Image.asset('assets/images/score_frame.png'),
                Text(
                  'Quiz App',
                  style: GoogleFonts.archivo(
                    fontSize: 20,
                    color: Color(0xfffF269BD),
                  ),
                ),
              ],
            ),

            SizedBox(height: 120),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => HomeScreen()),
                );
              },
              child: Text(
                'Stat Game',
                style: GoogleFonts.archivo(
                  fontSize: 20,
                  color: Color(0xfffF269BD),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
