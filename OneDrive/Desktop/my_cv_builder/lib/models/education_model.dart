class Education {
  int? id;
  int personalInfoId;
  String educationType; // 'high_school', 'intermediate', 'bachelor', 'master'
  String? degreeName; // Only for bachelor/master degrees
  String? instituteName;
  String? admissionYear;
  String passingYear;
  double? marksPercent;
  String? createdAt;

  Education({
    this.id,
    required this.personalInfoId,
    required this.educationType,
    this.degreeName,
    this.instituteName,
    this.admissionYear,
    required this.passingYear,
    this.marksPercent,
    this.createdAt,
  });

  // Convert Education object to Map
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'personalInfoId': personalInfoId,
      'educationType': educationType,
      'degreeName': degreeName,
      'instituteName': instituteName,
      'admissionYear': admissionYear,
      'passingYear': passingYear,
      'marksPercent': marksPercent,
      'created_at': createdAt,
    };
  }

  // Convert Map to Education object
  factory Education.fromMap(Map<String, dynamic> map) {
    return Education(
      id: map['id'],
      personalInfoId: map['personalInfoId'],
      educationType: map['educationType'],
      degreeName: map['degreeName'],
      instituteName: map['instituteName'],
      admissionYear: map['admissionYear'],
      passingYear: map['passingYear'],
      marksPercent: map['marksPercent'] != null ? double.tryParse(map['marksPercent'].toString()) : null,
      createdAt: map['created_at'],
    );
  }

  // Copy method for updating
  Education copyWith({
    int? id,
    int? personalInfoId,
    String? educationType,
    String? degreeName,
    String? instituteName,
    String? admissionYear,
    String? passingYear,
    double? marksPercent,
    String? createdAt,
  }) {
    return Education(
      id: id ?? this.id,
      personalInfoId: personalInfoId ?? this.personalInfoId,
      educationType: educationType ?? this.educationType,
      degreeName: degreeName ?? this.degreeName,
      instituteName: instituteName ?? this.instituteName,
      admissionYear: admissionYear ?? this.admissionYear,
      passingYear: passingYear ?? this.passingYear,
      marksPercent: marksPercent ?? this.marksPercent,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  String toString() {
    return 'Education(id: $id, personalInfoId: $personalInfoId, educationType: $educationType, degreeName: $degreeName, instituteName: $instituteName, admissionYear: $admissionYear, passingYear: $passingYear, marksPercent: $marksPercent, createdAt: $createdAt)';
  }
}

// Helper class for education types
class EducationType {
  static const String highSchool = 'high_school';
  static const String intermediate = 'intermediate';
  static const String bachelor = 'bachelor';
  static const String master = 'master';

  static List<String> get allTypes => [highSchool, intermediate, bachelor, master];

  static String getDisplayName(String type) {
    switch (type) {
      case highSchool:
        return 'High School';
      case intermediate:
        return 'Intermediate';
      case bachelor:
        return 'Bachelor\'s Degree';
      case master:
        return 'Master\'s Degree';
      default:
        return type;
    }
  }
}