import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'add_post_private_group_widget.dart' show AddPostPrivateGroupWidget;
import 'package:flutter/material.dart';

class AddPostPrivateGroupModel
    extends FlutterFlowModel<AddPostPrivateGroupWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  String? _textControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'content is required';
    }

    if (val.length < 2) {
      return 'Requires at least 2 characters.';
    }
    if (val.length > 300) {
      return 'Maximum 300 characters allowed, currently ${val.length}.';
    }

    return null;
  }

  bool isDataUploading_imageCaptured22 = false;
  FFUploadedFile uploadedLocalFile_imageCaptured22 =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');

  // Stores action output result for [Backend Call - API (upload post image)] action in IconButton widget.
  ApiCallResponse? apiResponse;

  @override
  void initState(BuildContext context) {
    textControllerValidator = _textControllerValidator;
  }

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
