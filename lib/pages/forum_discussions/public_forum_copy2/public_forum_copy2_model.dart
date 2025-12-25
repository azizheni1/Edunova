import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'public_forum_copy2_widget.dart' show PublicForumCopy2Widget;
import 'package:flutter/material.dart';

class PublicForumCopy2Model extends FlutterFlowModel<PublicForumCopy2Widget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for TextFieldApiKey widget.
  FocusNode? textFieldApiKeyFocusNode;
  TextEditingController? textFieldApiKeyTextController;
  String? Function(BuildContext, String?)?
      textFieldApiKeyTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldApiKeyFocusNode?.dispose();
    textFieldApiKeyTextController?.dispose();
  }
}
