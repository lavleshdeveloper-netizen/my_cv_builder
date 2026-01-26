import 'package:flutter/material.dart';
import 'package:resume_builder/utils/shared_prefs.dart';

class EducationPro extends ChangeNotifier {
  final TextEditingController degreeController = TextEditingController();
  final TextEditingController degreeMarksController = TextEditingController();
  final TextEditingController degreePassingYearController =
      TextEditingController();
  final TextEditingController twelfthMarksController = TextEditingController();
  final TextEditingController twelfthPassingYearController =
      TextEditingController();
  final TextEditingController highSchoolMarksController =
      TextEditingController();
  final TextEditingController highSchoolPassingYearController =
      TextEditingController();
  final FocusNode degreeNameNode = FocusNode();
  final FocusNode degreeMarksNode = FocusNode();
  final FocusNode degreePassingYearNode = FocusNode();
  final FocusNode twelfthMarksNode = FocusNode();
  final FocusNode twelfthPassingYearNode = FocusNode();
  final FocusNode highSchoolMarksNode = FocusNode();
  final FocusNode highSchoolPassingYearNode = FocusNode();

  @override
  void dispose() {
    degreeController.dispose();
    degreeMarksController.dispose();
    degreePassingYearController.dispose();
    twelfthMarksController.dispose();
    twelfthPassingYearController.dispose();
    highSchoolMarksController.dispose();
    highSchoolPassingYearController.dispose();
    super.dispose();
  }

  Future<void> loadStoredData() async {
    await StoredData.getData();
    degreeController.text = StoredData.degree ?? '';
    degreeMarksController.text = StoredData.degreeMarks ?? '';
    degreePassingYearController.text = StoredData.degreePassingYear ?? '';
    twelfthMarksController.text = StoredData.twelfthMarks ?? '';
    twelfthPassingYearController.text = StoredData.twelfthPassingYear ?? '';
    highSchoolMarksController.text = StoredData.highSchoolMarks ?? '';
    highSchoolPassingYearController.text =
        StoredData.highSchoolPassingYear ?? '';
    notifyListeners();
  }

  Future<void> onSave() async {
    await StoredData.saveEducation(
      degree: degreeController.text,
      degreeMarks: degreeMarksController.text,
      degreePassingYear: degreePassingYearController.text,
      twelfthMarks: twelfthMarksController.text,
      twelfthPassingYear: twelfthPassingYearController.text,
      highSchoolMarks: highSchoolMarksController.text,
      highSchoolPassingYear: highSchoolPassingYearController.text,
    );
  }
}
