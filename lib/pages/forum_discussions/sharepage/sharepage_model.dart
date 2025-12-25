import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'sharepage_widget.dart' show SharepageWidget;
import 'package:flutter/material.dart';

class SharepageModel extends FlutterFlowModel<SharepageWidget> {
  ///  Local state fields for this page.

  String? apiKey;

  String? postText;

  String? mediaURL;

  ///  State fields for stateful widgets in this page.

  // State field(s) for TextFieldPostText widget.
  FocusNode? textFieldPostTextFocusNode;
  TextEditingController? textFieldPostTextTextController;
  String? Function(BuildContext, String?)?
      textFieldPostTextTextControllerValidator;
  // State field(s) for TextFieldMediaURL widget.
  FocusNode? textFieldMediaURLFocusNode;
  TextEditingController? textFieldMediaURLTextController;
  String? Function(BuildContext, String?)?
      textFieldMediaURLTextControllerValidator;
  // State field(s) for TextFieldApiKey widget.
  FocusNode? textFieldApiKeyFocusNode;
  TextEditingController? textFieldApiKeyTextController;
  String? Function(BuildContext, String?)?
      textFieldApiKeyTextControllerValidator;
  // Stores action output result for [Backend Call - API (postAyrshare)] action in Button widget.
  ApiCallResponse? apiResult6xd;
  // State field(s) for CheckboxGroup widget.
  FormFieldController<List<String>>? checkboxGroupValueController;
  List<String>? get checkboxGroupValues => checkboxGroupValueController?.value;
  set checkboxGroupValues(List<String>? v) =>
      checkboxGroupValueController?.value = v;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldPostTextFocusNode?.dispose();
    textFieldPostTextTextController?.dispose();

    textFieldMediaURLFocusNode?.dispose();
    textFieldMediaURLTextController?.dispose();

    textFieldApiKeyFocusNode?.dispose();
    textFieldApiKeyTextController?.dispose();
  }
}
