import 'package:flutter/material.dart';
import 'package:resume_builder/utils/shared_prefs.dart';

class SkillsPro extends ChangeNotifier {
  TextEditingController skillsController = TextEditingController();
  Future<void> onSave() async {
    await StoredData.saveSkills(skills: skillsController.text);
  }

  Future<void> loadStoredData() async {
    skillsController.text = StoredData.skills ?? '';
    notifyListeners();
  }
}
