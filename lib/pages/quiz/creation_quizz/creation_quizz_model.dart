import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'creation_quizz_widget.dart' show CreationQuizzWidget;
import 'package:flutter/material.dart';

class CreationQuizzModel extends FlutterFlowModel<CreationQuizzWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for QuizTitleID widget.
  FocusNode? quizTitleIDFocusNode;
  TextEditingController? quizTitleIDTextController;
  String? Function(BuildContext, String?)? quizTitleIDTextControllerValidator;
  String? _quizTitleIDTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Enter quiz title is required';
    }

    if (val.length < 3) {
      return 'Minimum 3 characters!';
    }

    return null;
  }

  // State field(s) for QuizDescID widget.
  FocusNode? quizDescIDFocusNode;
  TextEditingController? quizDescIDTextController;
  String? Function(BuildContext, String?)? quizDescIDTextControllerValidator;
  String? _quizDescIDTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Add a brief description of your quiz is required';
    }

    if (val.length < 3) {
      return 'Minimum 3 characters!';
    }

    return null;
  }

  // State field(s) for QsTotalID widget.
  FocusNode? qsTotalIDFocusNode;
  TextEditingController? qsTotalIDTextController;
  String? Function(BuildContext, String?)? qsTotalIDTextControllerValidator;
  String? _qsTotalIDTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'e.g. 10 is required';
    }

    return null;
  }

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode1;
  TextEditingController? textController4;
  String? Function(BuildContext, String?)? textController4Validator;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode2;
  TextEditingController? textController5;
  String? Function(BuildContext, String?)? textController5Validator;
  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  QuizzInfoRecord? createdQuiz;

  @override
  void initState(BuildContext context) {
    quizTitleIDTextControllerValidator = _quizTitleIDTextControllerValidator;
    quizDescIDTextControllerValidator = _quizDescIDTextControllerValidator;
    qsTotalIDTextControllerValidator = _qsTotalIDTextControllerValidator;
  }

  @override
  void dispose() {
    quizTitleIDFocusNode?.dispose();
    quizTitleIDTextController?.dispose();

    quizDescIDFocusNode?.dispose();
    quizDescIDTextController?.dispose();

    qsTotalIDFocusNode?.dispose();
    qsTotalIDTextController?.dispose();

    textFieldFocusNode1?.dispose();
    textController4?.dispose();

    textFieldFocusNode2?.dispose();
    textController5?.dispose();
  }
}
