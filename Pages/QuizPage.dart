import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hello_flutter/Projects/Quiz_App/Models/ProviderModel.dart';
import 'package:hello_flutter/Projects/Quiz_App/Models/QuestionList.dart';
import 'package:hello_flutter/Projects/Quiz_App/Pages/AnalysePage.dart';

class Quizpage extends StatefulWidget {
  const Quizpage({super.key});

  @override
  State<Quizpage> createState() => _QuizpageState();
}

class _QuizpageState extends State<Quizpage> {
  Questionlist _questions = Questionlist();
  int numofQuest = 0;

  @override
  Widget build(BuildContext context) {
    numofQuest++;
    return numofQuest != 11
        ? Container(
            child: QuestionModel(
              Random().nextInt(_questions.questionList.length),
            ),
          )
        : Center(
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 99, 140, 172),
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                shadowColor: Colors.black,
                elevation: 5,
              ),
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => Analysepage()),
                );
              },
              label: Text(
                'Go to Analyse Page',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              icon: Icon(Icons.analytics, color: Colors.white),
            ),
          );
  }

  Widget QuestionModel(int randomNumQuest) {
    int correctAnswer = _questions.questionList[randomNumQuest].answer;
    List<int> options = [
      correctAnswer,
      correctAnswer + 1,
      correctAnswer - 1,
      correctAnswer + 2,
    ];

    options.shuffle();
    return Consumer(
      builder: (ctx, ref, child) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Row(),
            Container(
              margin: EdgeInsets.all(20),
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(25),
                gradient: LinearGradient(
                  colors: [
                    Color.fromARGB(255, 48, 91, 102).withOpacity(0.4),
                    Color.fromARGB(255, 59, 69, 77).withOpacity(0.4),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Text(
                _questions.questionList[randomNumQuest].question,
                style: TextStyle(
                  fontSize: 45,
                  fontWeight: FontWeight.bold,
                  decoration: TextDecoration.none,
                  color: Colors.white,
                ),
              ),
            ),
            SizedBox(height: 20),
            //cevapları buraya yazdır
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 99, 140, 172),
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                    shadowColor: Colors.black,
                    elevation: 5,
                  ),
                  onPressed: () {
                    ref.read(numberOfQuestions.notifier).state++;

                    if (options[0] == correctAnswer) {
                      ref.read(correctAnswer2.notifier).state++;
                    }
                    setState(() {});
                  },
                  child: Text(options[0].toString()),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 99, 140, 172),
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                    shadowColor: Colors.black,
                    elevation: 5,
                  ),
                  onPressed: () {
                    ref.read(numberOfQuestions.notifier).state++;

                    if (options[1] == correctAnswer) {
                      ref.read(correctAnswer2.notifier).state++;
                    }
                    setState(() {});
                  },
                  child: Text(options[1].toString()),
                ),
              ],
            ),
            SizedBox(height: 45),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 99, 140, 172),
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                    shadowColor: Colors.black,
                    elevation: 5,
                  ),
                  onPressed: () {
                    ref.read(numberOfQuestions.notifier).state++;

                    if (options[2] == correctAnswer) {
                      ref.read(correctAnswer2.notifier).state++;
                    }
                    setState(() {});
                  },
                  child: Text(options[2].toString()),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 99, 140, 172),
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                    shadowColor: Colors.black,
                    elevation: 5,
                  ),
                  onPressed: () {
                    ref.read(numberOfQuestions.notifier).state++;

                    if (options[3] == correctAnswer) {
                      ref.read(correctAnswer2.notifier).state++;
                    }
                    setState(() {});
                  },
                  child: Text(options[3].toString()),
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}
