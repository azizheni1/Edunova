import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'update_widget.dart' show UpdateWidget;
import 'package:flutter/material.dart';

class UpdateModel extends FlutterFlowModel<UpdateWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // Stores action output result for [Backend Call - Read Document] action in Update widget.
  TrainingRecord? getUp;
  // State field(s) for Task_Title widget.
  FocusNode? taskTitleFocusNode;
  TextEditingController? taskTitleTextController;
  String? Function(BuildContext, String?)? taskTitleTextControllerValidator;
  String? _taskTitleTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Task TItle Is Empty';
    }

    if (val.length < 3) {
      return '3';
    }
    if (val.length > 50) {
      return 'Maximum 50 characters allowed, currently ${val.length}.';
    }

    return null;
  }

  // State field(s) for Task_Description widget.
  FocusNode? taskDescriptionFocusNode;
  TextEditingController? taskDescriptionTextController;
  String? Function(BuildContext, String?)?
      taskDescriptionTextControllerValidator;
  String? _taskDescriptionTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Task Description *  Is Empty';
    }

    if (val.length < 3) {
      return '10';
    }
    if (val.length > 100) {
      return 'Maximum 100 characters allowed, currently ${val.length}.';
    }

    return null;
  }

  // State field(s) for Select_course widget.
  String? selectCourseValue;
  FormFieldController<String>? selectCourseValueController;
  // State field(s) for Diffuculty widget.
  String? diffucultyValue;
  FormFieldController<String>? diffucultyValueController;
  // State field(s) for date widget.
  FocusNode? dateFocusNode;
  TextEditingController? dateTextController;
  String? Function(BuildContext, String?)? dateTextControllerValidator;
  String? _dateTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Due Date * is  Is Empty';
    }

    return null;
  }

  // State field(s) for point widget.
  FocusNode? pointFocusNode;
  TextEditingController? pointTextController;
  String? Function(BuildContext, String?)? pointTextControllerValidator;
  String? _pointTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Max Points is required';
    }

    if (val.length < 0) {
      return 'Requires at least 0 characters.';
    }
    if (val.length > 3) {
      return 'Maximum 3 characters allowed, currently ${val.length}.';
    }
    if (!RegExp('^(?:[0-9]|1[0-9]|20)\$').hasMatch(val)) {
      return 'Invalid text';
    }
    return null;
  }

  // State field(s) for submission_type widget.
  String? submissionTypeValue;
  FormFieldController<String>? submissionTypeValueController;

  @override
  void initState(BuildContext context) {
    taskTitleTextControllerValidator = _taskTitleTextControllerValidator;
    taskDescriptionTextControllerValidator =
        _taskDescriptionTextControllerValidator;
    dateTextControllerValidator = _dateTextControllerValidator;
    pointTextControllerValidator = _pointTextControllerValidator;
  }

  @override
  void dispose() {
    taskTitleFocusNode?.dispose();
    taskTitleTextController?.dispose();

    taskDescriptionFocusNode?.dispose();
    taskDescriptionTextController?.dispose();

    dateFocusNode?.dispose();
    dateTextController?.dispose();

    pointFocusNode?.dispose();
    pointTextController?.dispose();
  }
}
