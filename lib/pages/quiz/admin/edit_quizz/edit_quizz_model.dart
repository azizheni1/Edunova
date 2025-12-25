import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'edit_quizz_widget.dart' show EditQuizzWidget;
import 'package:flutter/material.dart';

class EditQuizzModel extends FlutterFlowModel<EditQuizzWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for QuizTitle widget.
  FocusNode? quizTitleFocusNode;
  TextEditingController? quizTitleTextController;
  String? Function(BuildContext, String?)? quizTitleTextControllerValidator;
  String? _quizTitleTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Enter quiz title is required';
    }

    return null;
  }

  // State field(s) for QuizDesc widget.
  FocusNode? quizDescFocusNode;
  TextEditingController? quizDescTextController;
  String? Function(BuildContext, String?)? quizDescTextControllerValidator;
  String? _quizDescTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Add a brief description of your quiz is required';
    }

    return null;
  }

  // State field(s) for QsTotal widget.
  FocusNode? qsTotalFocusNode;
  TextEditingController? qsTotalTextController;
  String? Function(BuildContext, String?)? qsTotalTextControllerValidator;
  String? _qsTotalTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'e.g. 10 is required';
    }

    return null;
  }

  @override
  void initState(BuildContext context) {
    quizTitleTextControllerValidator = _quizTitleTextControllerValidator;
    quizDescTextControllerValidator = _quizDescTextControllerValidator;
    qsTotalTextControllerValidator = _qsTotalTextControllerValidator;
  }

  @override
  void dispose() {
    quizTitleFocusNode?.dispose();
    quizTitleTextController?.dispose();

    quizDescFocusNode?.dispose();
    quizDescTextController?.dispose();

    qsTotalFocusNode?.dispose();
    qsTotalTextController?.dispose();
  }
}
