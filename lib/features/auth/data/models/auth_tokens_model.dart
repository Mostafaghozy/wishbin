class AuthTokensModel {
  final String accessToken;
  final String? refreshToken;

  AuthTokensModel({required this.accessToken, this.refreshToken});

  factory AuthTokensModel.fromJson(Map<String, dynamic> json) {
    final data = json['data'] is Map
        ? Map<String, dynamic>.from(json['data'])
        : json;

    final tokens = data['tokens'] is Map
        ? Map<String, dynamic>.from(data['tokens'])
        : data;

    final accessToken = tokens['accessToken'];

    if (accessToken is! String || accessToken.isEmpty) {
      throw const FormatException(
        'Access token is missing from server response',
      );
    }

    return AuthTokensModel(
      accessToken: accessToken,
      refreshToken: tokens['refreshToken'] as String?,
    );
  }
}
