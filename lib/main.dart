import 'package:flutter/material.dart';
import 'quizBrain.dart';
import 'package:rflutter_alert/rflutter_alert.dart';

// INSTANCE OF 'quizBrain' CLASS //
QuizBrain quizKaKhopda = QuizBrain();

void main() => runApp(Quizzler());

// STLESS WIDGET //

class Quizzler extends StatelessWidget {
  @override
  Widget build(BuildContext context) {

    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.grey.shade900,
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 10.0),
            child: QuizPage(),
          ),
        ),
      ),
    );
  }
}

// STATEFULL WIDGET //

class QuizPage extends StatefulWidget {
  @override
  _QuizPageState createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {

  List<Icon> myIcons = [];    // LIST TO KEEP SCORE ICONS

  // CHECK ANSWER FUNCTION and ALERT PART //

  void checkAnswers(bool userAnswer) {
    if (myIcons.length == 12) {
      Alert(context: context, title: "CONGRATULATIONS", desc: "You fucked this quiz too like ur life").show();
      isFinished();
      myIcons.clear();
    }
    else {
      if (quizKaKhopda.getAnswer() == userAnswer) {
        myIcons.add(Icon(
          Icons.check,
          color: Colors.green,
        ));
      } else {
        myIcons.add(Icon(Icons.close, color: Colors.red));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[


     // QUESTION PART //

        Expanded(
          flex: 5,
          child: Padding(
            padding: EdgeInsets.all(10.0),
            child: Center(
              child: Text(
                quizKaKhopda.getQuestion(),
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 25.0,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ),

        // TRUE BUTTON PART //

        Expanded(
          child: Padding(
            padding: EdgeInsets.all(15.0),
            child: Container(
              color: Colors.green,
              child: TextButton(
                child: Text(
                  'True',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20.0,
                  ),
                ),
                onPressed: () {
                  checkAnswers(true);

                  setState(() {
                    quizKaKhopda.nextQuestion();
                  });
                },
              ),
            ),
          ),
        ),

        // FALSE BUTTON PART //

        Expanded(
          child: Padding(
            padding: EdgeInsets.all(15.0),
            child: Container(
              color: Colors.red,
              child: TextButton(
                onPressed: () {
                  checkAnswers(false);
                  setState(() {
                    quizKaKhopda.nextQuestion();
                  });
                },
                child: Text(
                  'False',
                  style: TextStyle(
                    fontSize: 20.0,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ),

        // ROW TO KEEP SCORE //

        Row(
          children: myIcons,
        )
      ],
    );
  }
}
