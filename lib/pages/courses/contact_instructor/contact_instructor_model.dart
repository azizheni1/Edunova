import '/flutter_flow/flutter_flow_util.dart';
import 'contact_instructor_widget.dart' show ContactInstructorWidget;
import 'package:flutter/material.dart';

class ContactInstructorModel extends FlutterFlowModel<ContactInstructorWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for Nom widget.
  FocusNode? nomFocusNode;
  TextEditingController? nomTextController;
  String? Function(BuildContext, String?)? nomTextControllerValidator;
  // State field(s) for emailAddress widget.
  FocusNode? emailAddressFocusNode;
  TextEditingController? emailAddressTextController;
  String? Function(BuildContext, String?)? emailAddressTextControllerValidator;
  // State field(s) for Sujet widget.
  FocusNode? sujetFocusNode;
  TextEditingController? sujetTextController;
  String? Function(BuildContext, String?)? sujetTextControllerValidator;
  // State field(s) for Message widget.
  FocusNode? messageFocusNode;
  TextEditingController? messageTextController;
  String? Function(BuildContext, String?)? messageTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    nomFocusNode?.dispose();
    nomTextController?.dispose();

    emailAddressFocusNode?.dispose();
    emailAddressTextController?.dispose();

    sujetFocusNode?.dispose();
    sujetTextController?.dispose();

    messageFocusNode?.dispose();
    messageTextController?.dispose();
  }
}
