class UserModel {
  final int userId;
  final String firstName;
  final String lastName;
  final String email;
  final String role;
  final String accessToken;
  final String? refreshToken;
  final String? accessTokenExpiresAtUtc;
  final String? refreshTokenExpiresAtUtc;

  UserModel({
    required this.userId,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.role,
    required this.accessToken,
    this.refreshToken,
    this.accessTokenExpiresAtUtc,
    this.refreshTokenExpiresAtUtc,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    final data = json['data'] is Map
        ? Map<String, dynamic>.from(json['data'])
        : json;

    final user = data['user'] is Map
        ? Map<String, dynamic>.from(data['user'])
        : data;

    final tokens = data['tokens'] is Map
        ? Map<String, dynamic>.from(data['tokens'])
        : data;

    final accessToken = tokens['accessToken'];

    if (accessToken is! String || accessToken.isEmpty) {
      throw const FormatException('Access token is missing');
    }

    return UserModel(
      userId: (user['userId'] as num).toInt(),
      firstName: user['firstName'] as String,
      lastName: user['lastName'] as String,
      email: user['email'] as String,
      role: user['role'].toString(),
      accessToken: accessToken,
      refreshToken: tokens['refreshToken'] as String?,
      accessTokenExpiresAtUtc: tokens['accessTokenExpiresAtUtc'] as String?,
      refreshTokenExpiresAtUtc: tokens['refreshTokenExpiresAtUtc'] as String?,
    );
  }
}
