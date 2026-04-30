import 'package:flutter/material.dart';
import 'package:hello_flutter/Projects/Quiz_App/Pages/QuizPage.dart';

class Homepage2 extends StatefulWidget {
  const Homepage2({super.key});

  @override
  State<Homepage2> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage2> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        shape: ShapeBorder.lerp(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(0),
          ), // başlangıç
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ), // bitiş
          0.7, // 0.0 → 1.0 arası değer (animasyon)
        ),
        backgroundColor: const Color.fromARGB(255, 36, 81, 127),
        title: Text("Quiz App", style: TextStyle(color: Colors.white)),
      ),
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color.fromARGB(255, 48, 91, 102),
                  Color.fromARGB(255, 59, 69, 77).withOpacity(0.5),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          Center(
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 20, 246, 103),
                padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Quizpage()),
                );
              },
              label: Text(
                "Start Quiz !",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              icon: Icon(Icons.flag_circle_outlined),
            ),
          ),
        ],
      ),
    );
  }
}
