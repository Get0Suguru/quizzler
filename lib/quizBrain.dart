import 'questions.dart';

int _questionNumber = 0;



class QuizBrain {

  // i know u feel a bit confused with the instance u made vs list for class //
  // ex - Question q1 = Question() => nomally making an object from class //
  // but in case of the list u already defined the type <there> (just like Question before q1) //
  // and most imp the elements of list does not have name like the variables ( q1 ) for compare they just made to work with nos //
  // hope i cleared it all //


  List<Question> _QuestionBank = [
    Question('Some cats are actually allergic to humans', true),
    Question('You can lead a cow down stairs but not up stairs.', false),
    Question('Approximately one quarter of human bones are in the feet.', true),
    Question('A slug\'s blood is green.', true),
    Question('Buzz Aldrin\'s mother\'s maiden name was \"Moon\".', true),
    Question('It is illegal to pee in the Ocean in Portugal.', true),
    Question(
        'No piece of square dry paper can be folded in half more than 7 times.',
        false),
    Question(
        'In London, UK, if you happen to die in the House of Parliament, you are technically entitled to a state funeral, because the building is considered too sacred a place.',
        true),
    Question(
        'The loudest sound produced by any animal is 188 decibels. That animal is the African Elephant.',
        false),
    Question(
        'The total surface area of two human lungs is approximately 70 square metres.',
        true),
    Question('Google was originally called \"Backrub\".', true),
    Question(
        'Chocolate affects a dog\'s heart and nervous system; a few ounces are enough to kill a small dog.',
        true),
    Question(
        'In West Virginia, USA, if you accidentally hit an animal with your car, you are free to take it home to eat.',
        true),
  ];
  // those functions act like a window between the waiter and the cheif so that no one can mess up with others work and imp things transfer
 void nextQuestion() {
   if(_questionNumber < _QuestionBank.length-1){
     _questionNumber++;
   }
 }

  String getQuestion() {
   return  _QuestionBank[_questionNumber].question;
  }

  bool getAnswer() {
    return _QuestionBank[_questionNumber].answer;
  }
}

// method to check to know whether the quiz finished or not if yes then make the code to show the popup using the package u imported

void isFinished() {
  _questionNumber = 0;

}