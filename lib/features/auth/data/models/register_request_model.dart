class RegisterRequestModel {
  final String email;
  final String username;
  final String password;
  final String firstName;
  final String lastName;

  RegisterRequestModel({
    required this.email,
    required this.username,
    required this.password,
    required this.firstName,
    required this.lastName,
  });

  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'username': username,
      'password': password,
      'firstName': firstName,
      'lastName': lastName,
    };
  }
}
