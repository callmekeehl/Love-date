import 'package:get/get.dart';

class DarkModeController extends GetxController {
  // store selected labels
  var selectedChoices = <String>[].obs;

  void toggleDarkMode(String label) {
    if (selectedChoices.contains(label)) {
      selectedChoices.remove(label);
    } else {
      selectedChoices.add(label);
    }
  }

  bool isSelected(String label) => selectedChoices.contains(label);
}
