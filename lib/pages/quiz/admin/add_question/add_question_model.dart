import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'add_question_widget.dart' show AddQuestionWidget;
import 'package:flutter/material.dart';

class AddQuestionModel extends FlutterFlowModel<AddQuestionWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for Question widget.
  FocusNode? questionFocusNode;
  TextEditingController? questionTextController;
  String? Function(BuildContext, String?)? questionTextControllerValidator;
  String? _questionTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Enter your question here... is required';
    }

    return null;
  }

  // State field(s) for OptionA widget.
  FocusNode? optionAFocusNode;
  TextEditingController? optionATextController;
  String? Function(BuildContext, String?)? optionATextControllerValidator;
  String? _optionATextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Option A is required';
    }

    return null;
  }

  // State field(s) for OptionB widget.
  FocusNode? optionBFocusNode;
  TextEditingController? optionBTextController;
  String? Function(BuildContext, String?)? optionBTextControllerValidator;
  String? _optionBTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Option B is required';
    }

    return null;
  }

  // State field(s) for OptionC widget.
  FocusNode? optionCFocusNode;
  TextEditingController? optionCTextController;
  String? Function(BuildContext, String?)? optionCTextControllerValidator;
  String? _optionCTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Option C is required';
    }

    return null;
  }

  // State field(s) for OptionD widget.
  FocusNode? optionDFocusNode;
  TextEditingController? optionDTextController;
  String? Function(BuildContext, String?)? optionDTextControllerValidator;
  // State field(s) for CorrectOption widget.
  FocusNode? correctOptionFocusNode;
  TextEditingController? correctOptionTextController;
  String? Function(BuildContext, String?)? correctOptionTextControllerValidator;

  @override
  void initState(BuildContext context) {
    questionTextControllerValidator = _questionTextControllerValidator;
    optionATextControllerValidator = _optionATextControllerValidator;
    optionBTextControllerValidator = _optionBTextControllerValidator;
    optionCTextControllerValidator = _optionCTextControllerValidator;
  }

  @override
  void dispose() {
    questionFocusNode?.dispose();
    questionTextController?.dispose();

    optionAFocusNode?.dispose();
    optionATextController?.dispose();

    optionBFocusNode?.dispose();
    optionBTextController?.dispose();

    optionCFocusNode?.dispose();
    optionCTextController?.dispose();

    optionDFocusNode?.dispose();
    optionDTextController?.dispose();

    correctOptionFocusNode?.dispose();
    correctOptionTextController?.dispose();
  }
}
