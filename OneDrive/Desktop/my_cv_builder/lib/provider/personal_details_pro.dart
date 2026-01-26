import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:image_picker/image_picker.dart';
import 'package:resume_builder/models/education_model.dart';
import 'package:resume_builder/models/user_careerObjective_model.dart';
import 'package:resume_builder/models/user_personalData_model.dart';
import 'package:resume_builder/models/user_prof_info.dart';
import 'package:resume_builder/models/user_skills_model.dart';
import 'package:resume_builder/utils/user_service.dart';
import '../utils/shared_prefs.dart';
import 'package:permission_handler/permission_handler.dart';

class PersonalDetailsPro extends ChangeNotifier {
  final userService = UserService();
  // Education Controllers
  TextEditingController highSchoolPassingYearController =
      TextEditingController();
  TextEditingController highSchoolMarksController = TextEditingController();
  TextEditingController intermediatePassingYearController =
      TextEditingController();
  TextEditingController intermediateMarksController = TextEditingController();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController numberController = TextEditingController();
  final TextEditingController skillController = TextEditingController();
  final TextEditingController objectiveController = TextEditingController();
  final TextEditingController professionController = TextEditingController();
  List<Map<String, dynamic>> employmentHistory = [];
  final FocusNode nameFocusNode = FocusNode();
  final FocusNode addressFocusNode = FocusNode();
  final FocusNode emailFocusNode = FocusNode();
  final FocusNode numberFocusNode = FocusNode();
  List<Map<String, dynamic>> skills = [];
  final String profileImg = '';
  String errorMsg = '';
  bool isLoading = false;
  String selectedExperience = '0-2 Years';
  String selectedEducation = 'Bachelor\'s Degree';
  int currentStep = 0;

  @override
  void dispose() {
    nameController.dispose();
    addressController.dispose();
    emailController.dispose();
    numberController.dispose();
    nameFocusNode.dispose();
    addressFocusNode.dispose();
    emailFocusNode.dispose();
    numberFocusNode.dispose();
    super.dispose();
  }

  Future<void> saveObjective() async {
    try {
      isLoading = true;
      final objectiveData = UserCareerobjectiveModel(
        objective: objectiveController.text,
      );
      await userService.insertUserData(
        user: objectiveData.tojson(),
        table: TableSelecter.careerObjective,
      );
    } catch (e) {
      errorMsg = e.toString();
    } finally {
      isLoading = false;
    }
  }

  // Future<void> savePersonalInfo() async {
  //   try {
  //     isLoading = true;
  //     final personalData = UserPersonaldataModel(
  //       id: null,
  //       name: nameController.text,
  //       email: emailController.text,
  //       dob: '',
  //       number: numberController.text,
  //       address: addressController.text,
  //       profileImge: profileImg,
  //     );
  //     await userService.insertUserData(
  //       user: personalData.toJson(),
  //       table: TableSelecter.personalInfo,
  //     );
  //   } catch (e) {
  //     errorMsg = e.toString();
  //     debugPrint('here is the error $errorMsg');
  //   } finally {
  //     isLoading = false;
  //   }
  // }
  Future<int> savePersonalInfo() async {
    try {
      isLoading = true;
      final personalData = UserPersonaldataModel(
        id: null,
        name: nameController.text,
        email: emailController.text,
        dob: '',
        number: numberController.text,
        address: addressController.text,
        profileImge: profileImg,
      );

      // Insert and get the generated ID
      final personalInfoId = await userService.insertUserDataAndGetId(
        user: personalData.toJson(),
        table: TableSelecter.personalInfo,
      );

      return personalInfoId; // Return the ID
    } catch (e) {
      errorMsg = e.toString();
      debugPrint('here is the error $errorMsg');
      throw Exception('Error saving personal info: $e');
    } finally {
      isLoading = false;
    }
  }

  Future<void> saveEducation({required int personalInfoId}) async {
    try {
      isLoading = true;

      // Save High School
      if (highSchoolPassingYearController.text.isNotEmpty) {
        final highSchoolData = Education(
          personalInfoId: personalInfoId,
          educationType: EducationType.highSchool,
          instituteName: '', // You can add controller if needed
          passingYear: highSchoolPassingYearController.text,
          marksPercent: highSchoolMarksController.text.isNotEmpty
              ? double.tryParse(highSchoolMarksController.text)
              : null,
        );
        await userService.insertUserData(
          user: highSchoolData.toMap(),
          table: TableSelecter.education,
        );
      }

      // Save Intermediate
      if (intermediatePassingYearController.text.isNotEmpty) {
        final intermediateData = Education(
          personalInfoId: personalInfoId,
          educationType: EducationType.intermediate,
          instituteName: '', // You can add controller if needed
          passingYear: intermediatePassingYearController.text,
          marksPercent: intermediateMarksController.text.isNotEmpty
              ? double.tryParse(intermediateMarksController.text)
              : null,
        );
        await userService.insertUserData(
          user: intermediateData.toMap(),
          table: TableSelecter.education,
        );
      }

      // Save Bachelor's Degree (if added)
      if (hasBachelorDegree &&
          bachelorDegree.degreeNameController.text.isNotEmpty &&
          bachelorDegree.passingYearController.text.isNotEmpty) {
        final bachelorData = Education(
          personalInfoId: personalInfoId,
          educationType: EducationType.bachelor,
          degreeName: bachelorDegree.degreeNameController.text,
          instituteName: bachelorDegree.instituteController.text,
          admissionYear: bachelorDegree.admissionYearController.text,
          passingYear: bachelorDegree.passingYearController.text,
          marksPercent: bachelorDegree.marksController.text.isNotEmpty
              ? double.tryParse(bachelorDegree.marksController.text)
              : null,
        );
        await userService.insertUserData(
          user: bachelorData.toMap(),
          table: TableSelecter.education,
        );
      }

      // Save Master's Degree (if added)
      if (hasMasterDegree &&
          masterDegree.degreeNameController.text.isNotEmpty &&
          masterDegree.passingYearController.text.isNotEmpty) {
        final masterData = Education(
          personalInfoId: personalInfoId,
          educationType: EducationType.master,
          degreeName: masterDegree.degreeNameController.text,
          instituteName: masterDegree.instituteController.text,
          admissionYear: masterDegree.admissionYearController.text,
          passingYear: masterDegree.passingYearController.text,
          marksPercent: masterDegree.marksController.text.isNotEmpty
              ? double.tryParse(masterDegree.marksController.text)
              : null,
        );
        await userService.insertUserData(
          user: masterData.toMap(),
          table: TableSelecter.education,
        );
      }
    } catch (e) {
      errorMsg = e.toString();
      debugPrint('Error saving education: $errorMsg');
      throw Exception('Error saving education: $e');
    } finally {
      isLoading = false;
    }
  }

  Future<void> saveProfessionalInfo({required int personalInfoId}) async {
    try {
      isLoading = true;
      final professionalData = UserProfInfo(
        profession: professionController.text,
        experenceLevel: selectedExperience,
        personalInfoId: personalInfoId,
      );
      await userService.insertUserData(
        user: professionalData.tojson(),
        table: TableSelecter.professionalInfo,
      );
    } catch (e) {
      errorMsg = e.toString();
      debugPrint('here is the error $errorMsg');
    } finally {
      isLoading = false;
    }
  }

  Future<void> saveSkills({required int personalInfoId}) async {
    try {
      isLoading = true;
      final skills = UserSkillsModel(
        personalInfoId: personalInfoId,
        skills: 'skills',
        lavel: 'lavel',
        years: selectedExperience,
      );
    } catch (e) {
    } finally {
      isLoading = false;
    }
  }

  void onEmploymentHistoryUpdated(List<Map<String, dynamic>> updatedList) {
    employmentHistory = updatedList;
    notifyListeners();
  }

  void onChangedEducationDropDown(String? newValue) {
    selectedEducation = newValue!;
    notifyListeners();
  }

  void onChangedExperianceDropDown(String? newValue) {
    selectedExperience = newValue!;
    notifyListeners();
  }

  void nextStep() {
    if (currentStep < 5) {
      if (currentStep == 0) {
        savePersonalInfo();
      } else if (currentStep == 4) {
        saveObjective();
      }
      currentStep++;
      notifyListeners();
    }
  }

  void previousStep() {
    if (currentStep > 0) {
      currentStep--;
      notifyListeners();
    }
  }

  void removeSkill(int index) {
    skills.removeAt(index);
    notifyListeners();
  }

  void updateSkillLevel(int index, double level) {
    skills[index]['level'] = level.round();
    notifyListeners();
  }

  // Higher Education (Optional)
  bool hasBachelorDegree = false;
  bool hasMasterDegree = false;

  Degree bachelorDegree = Degree();
  Degree masterDegree = Degree();

  void addBachelorDegree() {
    hasBachelorDegree = true;
    notifyListeners();
  }

  void removeBachelorDegree() {
    hasBachelorDegree = false;
    bachelorDegree = Degree(); // Reset fields
    notifyListeners();
  }

  void addMasterDegree() {
    hasMasterDegree = true;
    notifyListeners();
  }

  void removeMasterDegree() {
    hasMasterDegree = false;
    masterDegree = Degree(); // Reset fields
    notifyListeners();
  }

  Future<void> loadStoredData() async {
    await StoredData.getData();
    nameController.text = StoredData.name ?? '';
    addressController.text = StoredData.address ?? '';
    emailController.text = StoredData.email ?? '';
    numberController.text = StoredData.number ?? '';
    notifyListeners();
  }

  Future<void> imagePicker({required ImageSource imageSource}) async {
    final ImagePicker picker = ImagePicker();

    try {
      // Handle permission based on source
      PermissionStatus status;
      if (imageSource == ImageSource.camera) {
        status = await Permission.camera.request();
        if (status.isGranted) {}
      } else {
        status = await Permission.photos.request();
      }

      // Check if permission is granted
      if (status.isGranted) {
        final XFile? pickedFile = await picker.pickImage(
          source: imageSource,
          imageQuality: 85, // Optional: reduce size
        );

        if (pickedFile != null) {
          // Success: Do something with the image
          debugPrint('Image picked: ${pickedFile.path}');
          // Example: Save path, upload, or update provider
          // await saveImagePath(pickedFile.path);
        } else {
          debugPrint('User canceled image selection');
        }
      } else if (status.isPermanentlyDenied) {
        // Permission permanently denied - guide user to settings
        await openAppSettings();
        debugPrint('Permission permanently denied. Opening settings...');
      } else {
        debugPrint('Permission denied by user');
      }
    } catch (e) {
      debugPrint('Error picking image: $e');
    }
  }
}

class Degree {
  TextEditingController degreeNameController = TextEditingController();
  TextEditingController instituteController = TextEditingController();
  TextEditingController admissionYearController = TextEditingController();
  TextEditingController passingYearController = TextEditingController();
  TextEditingController marksController = TextEditingController();
}
