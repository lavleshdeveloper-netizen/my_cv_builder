import 'package:shared_preferences/shared_preferences.dart';

class StoredData {
  static String? name;
  static String? address;
  static String? email;
  static String? number;
  static String? degree;
  static String? degreeMarks;
  static String? degreePassingYear;
  static String? twelfthMarks;
  static String? twelfthPassingYear;
  static String? highSchoolMarks;
  static String? highSchoolPassingYear;
  static String? companyName;
  static String? jobTitle;
  static String? startDate;
  static String? endDate;
  static String? details;
  static String? skills;
  static String? objective;

  static Future<void> getData() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    name = prefs.getString('name');
    address = prefs.getString('address');
    email = prefs.getString('email');
    number = prefs.getString('number');
    degree = prefs.getString('degree');
    degreeMarks = prefs.getString('degreeMarks');
    degreePassingYear = prefs.getString('degreePassingYear');
    twelfthMarks = prefs.getString('twelfthMarks');
    twelfthPassingYear = prefs.getString('twelfthPassingYear');
    highSchoolMarks = prefs.getString('highSchoolMarks');
    highSchoolPassingYear = prefs.getString('highSchoolPassingYear');
    companyName = prefs.getString('companyName');
    jobTitle = prefs.getString('jobTitle');
    startDate = prefs.getString('startDate');
    endDate = prefs.getString('endDate');
    details = prefs.getString('details');
    skills = prefs.getString('skills');
    objective = prefs.getString('objective');
  }

  static Future<void> saveProfile({
    required String name,
    required String address,
    required String email,
    required String number,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString('name', name);
    prefs.setString('address', address);
    prefs.setString('email', email);
    prefs.setString('number', number);
  }

  static Future<void> saveEducation({
    required String degree,
    required String degreeMarks,
    required String degreePassingYear,
    required String twelfthMarks,
    required String twelfthPassingYear,
    required String highSchoolMarks,
    required String highSchoolPassingYear,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString('degree', degree);
    prefs.setString('degreeMarks', degreeMarks);
    prefs.setString('degreePassingYear', degreePassingYear);
    prefs.setString('twelfthMarks', twelfthMarks);
    prefs.setString('twelfthPassingYear', twelfthPassingYear);
    prefs.setString('highSchoolMarks', highSchoolMarks);
    prefs.setString('highSchoolPassingYear', highSchoolPassingYear);
  }

  static Future<void> saveExperience({
    required String companyName,
    required String jobTitle,
    required String startDate,
    required String endDate,
    required String details,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString('companyName', companyName);
    prefs.setString('jobTitle', jobTitle);
    prefs.setString('startDate', startDate);
    prefs.setString('endDate', endDate);
    prefs.setString('details', details);
  }

  static Future<void> saveSkills({required String skills}) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString('skills', skills);
  }

  static Future<void> saveObjective({required String objective}) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString('objective', objective);
  }
}
