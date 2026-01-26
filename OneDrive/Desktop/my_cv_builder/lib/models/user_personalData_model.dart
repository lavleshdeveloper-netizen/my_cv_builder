class UserPersonaldataModel {
  final int? id;
  final String name;
  final String email;
  final String dob;
  final String number;
  final String address;
  final String profileImge;

 const UserPersonaldataModel({
    this.id,
    required this.name,
    required this.email,
    required this.dob,
    required this.number,
    required this.address,
    required this.profileImge,
    
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'dob': dob,
      'number': number,
      'address': address,
      'profileImg': profileImge,
    };
  }

  factory UserPersonaldataModel.fromJson(Map<String, dynamic> map) {
    return UserPersonaldataModel(
      id: map['id'],
      name: map['name'] ?? '',
      email: map['email'] ?? '',
      dob: map['dob'] ?? '',
      number: map['number'] ?? '',
      address: map['address'] ?? '',
      profileImge: map['profileImg'] ?? '',
    );
  }
}
