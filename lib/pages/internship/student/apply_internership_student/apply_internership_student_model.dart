import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'apply_internership_student_widget.dart'
    show ApplyInternershipStudentWidget;
import 'package:flutter/material.dart';

class ApplyInternershipStudentModel
    extends FlutterFlowModel<ApplyInternershipStudentWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for firstname widget.
  FocusNode? firstnameFocusNode;
  TextEditingController? firstnameTextController;
  String? Function(BuildContext, String?)? firstnameTextControllerValidator;
  String? _firstnameTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'first name is required';
    }

    return null;
  }

  // State field(s) for lastname widget.
  FocusNode? lastnameFocusNode;
  TextEditingController? lastnameTextController;
  String? Function(BuildContext, String?)? lastnameTextControllerValidator;
  String? _lastnameTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return ' last name is required';
    }

    return null;
  }

  // State field(s) for email widget.
  FocusNode? emailFocusNode;
  TextEditingController? emailTextController;
  String? Function(BuildContext, String?)? emailTextControllerValidator;
  String? _emailTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'email is required';
    }

    if (!RegExp(kTextValidatorEmailRegex).hasMatch(val)) {
      return 'Bad email form';
    }
    return null;
  }

  // State field(s) for number widget.
  FocusNode? numberFocusNode;
  TextEditingController? numberTextController;
  String? Function(BuildContext, String?)? numberTextControllerValidator;
  String? _numberTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Phoner Number is required';
    }

    if (!RegExp('^[0-9]+\$').hasMatch(val)) {
      return 'Only number';
    }
    return null;
  }

  // State field(s) for letter widget.
  FocusNode? letterFocusNode;
  TextEditingController? letterTextController;
  String? Function(BuildContext, String?)? letterTextControllerValidator;
  String? _letterTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Motivation Letter is required';
    }

    return null;
  }

  bool isDataUploading_imageCaptured12 = false;
  FFUploadedFile uploadedLocalFile_imageCaptured12 =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');

  // Stores action output result for [Backend Call - API (upload internership Image to imgBB)] action in Button widget.
  ApiCallResponse? apiResponce;

  @override
  void initState(BuildContext context) {
    firstnameTextControllerValidator = _firstnameTextControllerValidator;
    lastnameTextControllerValidator = _lastnameTextControllerValidator;
    emailTextControllerValidator = _emailTextControllerValidator;
    numberTextControllerValidator = _numberTextControllerValidator;
    letterTextControllerValidator = _letterTextControllerValidator;
  }

  @override
  void dispose() {
    firstnameFocusNode?.dispose();
    firstnameTextController?.dispose();

    lastnameFocusNode?.dispose();
    lastnameTextController?.dispose();

    emailFocusNode?.dispose();
    emailTextController?.dispose();

    numberFocusNode?.dispose();
    numberTextController?.dispose();

    letterFocusNode?.dispose();
    letterTextController?.dispose();
  }
}
