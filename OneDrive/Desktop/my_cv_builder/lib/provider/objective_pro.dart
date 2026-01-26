import 'package:flutter/material.dart';
import 'package:resume_builder/utils/shared_prefs.dart';

class ObjectivePro extends ChangeNotifier {
  final TextEditingController objectiveController = TextEditingController();
  final FocusNode objectiveNode = FocusNode();

  Future<void> loadStoredData() async {
    objectiveController.text = StoredData.objective ?? '';
    notifyListeners();
  }

  Future<void> onSave() async {
    await StoredData.saveObjective(objective: objectiveController.text);
  }
}
