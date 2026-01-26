class UserCareerobjectiveModel {
  final String objective;
  const UserCareerobjectiveModel({required this.objective});

  Map<String, dynamic> tojson() {
    return {'objective': objective};
  }

  factory UserCareerobjectiveModel.fromJson(Map<String, String> json) {
    return UserCareerobjectiveModel(objective: json['objective'] ?? '');
  }
}
