import '/flutter_flow/flutter_flow_util.dart';
import 'quiz_taking_widget.dart' show QuizTakingWidget;
import 'package:flutter/material.dart';

class QuizTakingModel extends FlutterFlowModel<QuizTakingWidget> {
  ///  Local state fields for this page.

  List<String> selectedOption = [];
  void addToSelectedOption(String item) => selectedOption.add(item);
  void removeFromSelectedOption(String item) => selectedOption.remove(item);
  void removeAtIndexFromSelectedOption(int index) =>
      selectedOption.removeAt(index);
  void insertAtIndexInSelectedOption(int index, String item) =>
      selectedOption.insert(index, item);
  void updateSelectedOptionAtIndex(int index, Function(String) updateFn) =>
      selectedOption[index] = updateFn(selectedOption[index]);

  int? currentIndex = 0;

  int? score = 0;

  ///  State fields for stateful widgets in this page.

  // State field(s) for PageView widget.
  PageController? pageViewController;

  int get pageViewCurrentIndex => pageViewController != null &&
          pageViewController!.hasClients &&
          pageViewController!.page != null
      ? pageViewController!.page!.round()
      : 0;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
