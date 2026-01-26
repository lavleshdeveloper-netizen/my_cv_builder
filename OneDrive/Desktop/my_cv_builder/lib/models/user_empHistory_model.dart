class UserEmphistoryModel {
  final String companyName;
  final String position;
  final String startDate;
  final String endDate;
  final String description;
  final bool currnetJob;

  UserEmphistoryModel({
    required this.companyName,
    required this.position,
    required this.startDate,
    required this.endDate,
    required this.description,
    required this.currnetJob,
  });

  Map<String, dynamic> json() {
    return {
      'company': companyName,
      'position': position,
      'startDate': startDate,
      'endDate': endDate,
      'description': description,
      'currentJob': currnetJob,
    };
  }

  factory UserEmphistoryModel.fromJson(Map<String, dynamic> json) {
    return UserEmphistoryModel(
      companyName: json['company'],
      position: json['position'],
      startDate: json['startDate'],
      endDate: json['endDate'],
      description: json['description'],
      currnetJob: json['currentJob'],
    );
  }
}
