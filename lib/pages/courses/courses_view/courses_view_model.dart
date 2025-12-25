import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'courses_view_widget.dart' show CoursesViewWidget;
import 'package:flutter/material.dart';

class CoursesViewModel extends FlutterFlowModel<CoursesViewWidget> {
  ///  Local state fields for this page.

  String? search = 'empty';

  ///  State fields for stateful widgets in this page.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
