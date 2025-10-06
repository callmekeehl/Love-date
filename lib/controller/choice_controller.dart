import 'package:get/get.dart';

class ChoiceController extends GetxController {
  // store selected labels
  var selectedChoices = <String>[].obs;

  void toggleChoice(String label) {
    if (selectedChoices.contains(label)) {
      selectedChoices.remove(label);
    } else {
      selectedChoices.add(label);
    }
  }

  bool isSelected(String label) => selectedChoices.contains(label);
}
