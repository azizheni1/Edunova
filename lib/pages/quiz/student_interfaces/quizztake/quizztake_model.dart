import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'quizztake_widget.dart' show QuizztakeWidget;
import 'package:flutter/material.dart';

class QuizztakeModel extends FlutterFlowModel<QuizztakeWidget> {
  ///  Local state fields for this page.

  List<String> answers = [];
  void addToAnswers(String item) => answers.add(item);
  void removeFromAnswers(String item) => answers.remove(item);
  void removeAtIndexFromAnswers(int index) => answers.removeAt(index);
  void insertAtIndexInAnswers(int index, String item) =>
      answers.insert(index, item);
  void updateAnswersAtIndex(int index, Function(String) updateFn) =>
      answers[index] = updateFn(answers[index]);

  int? score = 0;

  List<int> questionScores = [];
  void addToQuestionScores(int item) => questionScores.add(item);
  void removeFromQuestionScores(int item) => questionScores.remove(item);
  void removeAtIndexFromQuestionScores(int index) =>
      questionScores.removeAt(index);
  void insertAtIndexInQuestionScores(int index, int item) =>
      questionScores.insert(index, item);
  void updateQuestionScoresAtIndex(int index, Function(int) updateFn) =>
      questionScores[index] = updateFn(questionScores[index]);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
