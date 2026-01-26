class UserProfInfo {
  final int personalInfoId;
  final String profession;
  final String experenceLevel;
  final String? linkedIn;
  final String? github;
  final String? website;

  UserProfInfo({
    required this.personalInfoId,
    required this.profession,
    required this.experenceLevel,
    this.github,
    this.linkedIn,
    this.website,
  });

  Map<String, dynamic> tojson() {
    return {
      'personalInfoId': personalInfoId,
      'profession': profession,
      'experienceLevel': experenceLevel,
      'linkedin': github,
      'github': linkedIn,
      'website': website,
    };
  }

  factory UserProfInfo.fromJson(Map<String, dynamic> json) {
    return UserProfInfo(
      personalInfoId: json['personalInfoId'],
      profession: json['profession'],
      experenceLevel: json['experienceLevel'],
      github: json['linkedin'],
      linkedIn: json['github'],
      website: json['website'],
    );
  }
}
