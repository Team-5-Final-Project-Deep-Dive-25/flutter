class RegisterModel {
  String email;
  String password;
  String name;
  String gender;
  String address;

  RegisterModel({
    required this.email,
    required this.password,
    required this.name,
    required this.gender,
    required this.address,
  });

  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'password': password,
      'name': name,
      'gender': gender,
      'address': address,
    };
  }

  factory RegisterModel.fromJson(Map<String, dynamic> json) {
    return RegisterModel(
      email: json['email'],
      password: json['password'],
      name: json['name'],
      gender: json['gender'],
      address: json['address'],
    );
  }
}
