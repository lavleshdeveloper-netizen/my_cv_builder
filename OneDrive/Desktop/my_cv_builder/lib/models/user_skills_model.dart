class UserSkillsModel {
  final int personalInfoId;
  final String skills;
  final String lavel;
  final String years;

  UserSkillsModel({
    required this.personalInfoId,
    required this.skills,
    required this.lavel,
    required this.years,
  });
  Map<String, dynamic> json() {
    return {
      'personalInfoId': personalInfoId,
      'skillName': skills,
      'lavel': lavel,
      'years': years,
    };
  }

  factory UserSkillsModel.fromJson(Map<String, dynamic> json) {
    return UserSkillsModel(
      personalInfoId: json['personalInfoId'],
      skills: json['skillName'],
      lavel: json['level'],
      years: json['years'],
    );
  }
}
