import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'api_quiz_page_widget.dart' show ApiQuizPageWidget;
import 'package:flutter/material.dart';

class ApiQuizPageModel extends FlutterFlowModel<ApiQuizPageWidget> {
  ///  Local state fields for this page.

  List<String> answersapi = [];
  void addToAnswersapi(String item) => answersapi.add(item);
  void removeFromAnswersapi(String item) => answersapi.remove(item);
  void removeAtIndexFromAnswersapi(int index) => answersapi.removeAt(index);
  void insertAtIndexInAnswersapi(int index, String item) =>
      answersapi.insert(index, item);
  void updateAnswersapiAtIndex(int index, Function(String) updateFn) =>
      answersapi[index] = updateFn(answersapi[index]);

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

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (OpenTriviaQuiz)] action in ApiQuizPage widget.
  ApiCallResponse? apiQuiz;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
