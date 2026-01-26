import 'package:flutter/material.dart';
import 'package:resume_builder/utils/shared_prefs.dart';

class ExperiencePro extends ChangeNotifier {
  final TextEditingController companyNameController = TextEditingController();
  final TextEditingController jobTitlesController = TextEditingController();
  final TextEditingController startDateController = TextEditingController();
  final TextEditingController endDateController = TextEditingController();
  final TextEditingController detailsController = TextEditingController();

  final FocusNode companyName = FocusNode();
  final FocusNode jobTitles = FocusNode();
  final FocusNode startDate = FocusNode();
  final FocusNode endDate = FocusNode();
  final FocusNode details = FocusNode();

  Future<void> loadStoredData() async {
    companyNameController.text = StoredData.companyName ?? '';
    jobTitlesController.text = StoredData.jobTitle ?? '';
    startDateController.text = StoredData.startDate ?? '';
    endDateController.text = StoredData.endDate ?? '';
    detailsController.text = StoredData.details ?? '';
    notifyListeners();
  }

  @override
  void dispose() {
    companyNameController.dispose();
    jobTitlesController.dispose();
    startDateController.dispose();
    endDateController.dispose();
    detailsController.dispose();
    super.dispose();
  }

  Future<void> onSave() async {
    await StoredData.saveExperience(
      companyName: companyNameController.text,
      jobTitle: jobTitlesController.text,
      startDate: startDateController.text,
      endDate: endDateController.text,
      details: detailsController.text,
    );
  }
}
