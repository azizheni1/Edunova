import '/flutter_flow/flutter_flow_calendar.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'planning_calendarview_widget.dart' show PlanningCalendarviewWidget;
import 'package:flutter/material.dart';

class PlanningCalendarviewModel
    extends FlutterFlowModel<PlanningCalendarviewWidget> {
  ///  Local state fields for this page.

  DateTime? selectedDate;

  DateTime? selectedTime;

  String searchText = '';

  ///  State fields for stateful widgets in this page.

  // State field(s) for Calendar widget.
  DateTimeRange? calendarSelectedDay;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;

  @override
  void initState(BuildContext context) {
    calendarSelectedDay = DateTimeRange(
      start: DateTime.now().startOfDay,
      end: DateTime.now().endOfDay,
    );
  }

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
