import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'add_internship_widget.dart' show AddInternshipWidget;
import 'package:flutter/material.dart';

class AddInternshipModel extends FlutterFlowModel<AddInternshipWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  bool isDataUploading_imageCaptured = false;
  FFUploadedFile uploadedLocalFile_imageCaptured =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');

  // Stores action output result for [Backend Call - API (upload internership Image to imgBB)] action in Button widget.
  ApiCallResponse? apiResponce;
  // State field(s) for job widget.
  FocusNode? jobFocusNode;
  TextEditingController? jobTextController;
  String? Function(BuildContext, String?)? jobTextControllerValidator;
  String? _jobTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Enter job title is required';
    }

    return null;
  }

  // State field(s) for company widget.
  FocusNode? companyFocusNode;
  TextEditingController? companyTextController;
  String? Function(BuildContext, String?)? companyTextControllerValidator;
  String? _companyTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Enter company name is required';
    }

    return null;
  }

  // State field(s) for categorie widget.
  FocusNode? categorieFocusNode;
  TextEditingController? categorieTextController;
  String? Function(BuildContext, String?)? categorieTextControllerValidator;
  String? _categorieTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Categorie is required';
    }

    return null;
  }

  // State field(s) for description widget.
  FocusNode? descriptionFocusNode;
  TextEditingController? descriptionTextController;
  String? Function(BuildContext, String?)? descriptionTextControllerValidator;
  String? _descriptionTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Describe the internship role and responsibilities is required';
    }

    return null;
  }

  // State field(s) for requirements widget.
  FocusNode? requirementsFocusNode;
  TextEditingController? requirementsTextController;
  String? Function(BuildContext, String?)? requirementsTextControllerValidator;
  String? _requirementsTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'List the required skills and qualifications is required';
    }

    return null;
  }

  // State field(s) for location widget.
  FocusNode? locationFocusNode;
  TextEditingController? locationTextController;
  String? Function(BuildContext, String?)? locationTextControllerValidator;
  String? _locationTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Enter location or Remote is required';
    }

    return null;
  }

  // State field(s) for minsalary widget.
  FocusNode? minsalaryFocusNode;
  TextEditingController? minsalaryTextController;
  String? Function(BuildContext, String?)? minsalaryTextControllerValidator;
  String? _minsalaryTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Min salary is required';
    }

    if (!RegExp('^[0-9]+(\\.[0-9]+)?\$').hasMatch(val)) {
      return 'Only Number ';
    }
    return null;
  }

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController8;
  String? Function(BuildContext, String?)? textController8Validator;
  String? _textController8Validator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Max salary is required';
    }

    if (!RegExp('^[0-9]+(\\.[0-9]+)?\$').hasMatch(val)) {
      return '^[0-9]+(\\.[0-9]+)?\$';
    }
    return null;
  }

  // State field(s) for deadline widget.
  FocusNode? deadlineFocusNode;
  TextEditingController? deadlineTextController;
  String? Function(BuildContext, String?)? deadlineTextControllerValidator;
  String? _deadlineTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Deadline is required';
    }

    return null;
  }

  // State field(s) for duration widget.
  FocusNode? durationFocusNode;
  TextEditingController? durationTextController;
  String? Function(BuildContext, String?)? durationTextControllerValidator;
  String? _durationTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return ' Duration is required';
    }

    return null;
  }

  @override
  void initState(BuildContext context) {
    jobTextControllerValidator = _jobTextControllerValidator;
    companyTextControllerValidator = _companyTextControllerValidator;
    categorieTextControllerValidator = _categorieTextControllerValidator;
    descriptionTextControllerValidator = _descriptionTextControllerValidator;
    requirementsTextControllerValidator = _requirementsTextControllerValidator;
    locationTextControllerValidator = _locationTextControllerValidator;
    minsalaryTextControllerValidator = _minsalaryTextControllerValidator;
    textController8Validator = _textController8Validator;
    deadlineTextControllerValidator = _deadlineTextControllerValidator;
    durationTextControllerValidator = _durationTextControllerValidator;
  }

  @override
  void dispose() {
    jobFocusNode?.dispose();
    jobTextController?.dispose();

    companyFocusNode?.dispose();
    companyTextController?.dispose();

    categorieFocusNode?.dispose();
    categorieTextController?.dispose();

    descriptionFocusNode?.dispose();
    descriptionTextController?.dispose();

    requirementsFocusNode?.dispose();
    requirementsTextController?.dispose();

    locationFocusNode?.dispose();
    locationTextController?.dispose();

    minsalaryFocusNode?.dispose();
    minsalaryTextController?.dispose();

    textFieldFocusNode?.dispose();
    textController8?.dispose();

    deadlineFocusNode?.dispose();
    deadlineTextController?.dispose();

    durationFocusNode?.dispose();
    durationTextController?.dispose();
  }
}
