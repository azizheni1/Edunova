import '/flutter_flow/flutter_flow_util.dart';
import '/pages/forum_discussions/menu/menu_widget.dart';
import '/index.dart';
import 'interface_chats_copy_widget.dart' show InterfaceChatsCopyWidget;
import 'package:flutter/material.dart';

class InterfaceChatsCopyModel
    extends FlutterFlowModel<InterfaceChatsCopyWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for menu component.
  late MenuModel menuModel;

  @override
  void initState(BuildContext context) {
    menuModel = createModel(context, () => MenuModel());
  }

  @override
  void dispose() {
    menuModel.dispose();
  }
}
