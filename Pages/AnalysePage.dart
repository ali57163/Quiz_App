import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hello_flutter/Projects/Quiz_App/Models/ProviderModel.dart';
import 'package:hello_flutter/Projects/Quiz_App/Pages/HomePage.dart';

class Analysepage extends StatefulWidget {
  const Analysepage({super.key});

  @override
  State<Analysepage> createState() => _AnalysepageState();
}

class _AnalysepageState extends State<Analysepage> {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color.fromARGB(255, 89, 167, 186),
                Color.fromARGB(255, 60, 126, 180).withOpacity(0.5),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),

        Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Row(),
            SizedBox(height: 50),
            Text(
              "Analyse Page",
              style: GoogleFonts.aboreto(
                decoration: TextDecoration.none,
                fontSize: 40,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            SizedBox(height: 100),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 60),

              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(25),
                gradient: LinearGradient(
                  colors: [
                    const Color.fromARGB(255, 59, 130, 254).withOpacity(0.4),
                    const Color.fromARGB(255, 49, 69, 253).withOpacity(0.4),
                  ],
                ),
              ),
              child: Consumer(
                builder: (context, ref, child) {
                  int numofQuest2 = ref.watch(numberOfQuestions);
                  int correctAnswer3 = ref.watch(correctAnswer2);

                  return Text(
                    "$correctAnswer3 / $numofQuest2",
                    style: GoogleFonts.abel(
                      decoration: TextDecoration.none,
                      fontSize: 24,
                      color: Colors.white,
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 50),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blueAccent.withOpacity(0.4),
              ),
              onPressed: () {
                Navigator.of(
                  context,
                ).push(MaterialPageRoute(builder: (_) => Homepage2()));
              },
              label: Text(
                "Start Quiz Again",
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
