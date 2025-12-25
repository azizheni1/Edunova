import '/flutter_flow/flutter_flow_util.dart';
import '/pages/forum_discussions/menu/menu_widget.dart';
import 'interface_chats_widget.dart' show InterfaceChatsWidget;
import 'package:flutter/material.dart';

class InterfaceChatsModel extends FlutterFlowModel<InterfaceChatsWidget> {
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
