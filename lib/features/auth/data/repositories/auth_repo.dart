import 'package:wishbin/features/auth/data/datasources/auth_remote_datasource.dart';

import '../../../../core/network/api_exception.dart';
import '../../../../core/storage/token_storage.dart';

import '../models/auth_tokens_model.dart';
import '../models/login_request_model.dart';
import '../models/register_request_model.dart';

class AuthRepo {
  final AuthRemoteDataSource remoteDataSource;
  final TokenStorage tokenStorage;

  AuthRepo({required this.remoteDataSource, required this.tokenStorage});

  Future<AuthTokensModel> login(LoginRequestModel request) async {
    final response = await remoteDataSource.login(request);

    final tokens = AuthTokensModel.fromJson(response);

    await tokenStorage.saveTokens(
      accessToken: tokens.accessToken,
      refreshToken: tokens.refreshToken,
    );

    return tokens;
  }

  Future<AuthTokensModel> register(RegisterRequestModel request) async {
    final response = await remoteDataSource.register(request);

    final tokens = AuthTokensModel.fromJson(response);

    await tokenStorage.saveTokens(
      accessToken: tokens.accessToken,
      refreshToken: tokens.refreshToken,
    );

    return tokens;
  }

  Future<AuthTokensModel> refreshToken() async {
    final refreshToken = await tokenStorage.getRefreshToken();

    if (refreshToken == null || refreshToken.isEmpty) {
      throw const ApiExceptions(detail: 'Refresh token is not available');
    }

    final response = await remoteDataSource.refresh(refreshToken);

    final tokens = AuthTokensModel.fromJson(response);

    await tokenStorage.saveTokens(
      accessToken: tokens.accessToken,
      refreshToken: tokens.refreshToken ?? refreshToken,
    );

    return tokens;
  }

  Future<void> logout() async {
    final refreshToken = await tokenStorage.getRefreshToken();

    if (refreshToken == null || refreshToken.isEmpty) {
      await tokenStorage.clearTokens();
      return;
    }

    try {
      await remoteDataSource.logout(refreshToken);
    } finally {
      await tokenStorage.clearTokens();
    }
  }

  Future<Map<String, dynamic>> getCurrentUser() {
    return remoteDataSource.getCurrentUser();
  }

  Future<Map<String, dynamic>> sendVerificationOtp(String email) {
    return remoteDataSource.sendVerificationOtp(email);
  }

  Future<Map<String, dynamic>> verifyEmailOtp({
    required String email,
    required String code,
  }) {
    return remoteDataSource.verifyEmailOtp(email: email, code: code);
  }

  Future<Map<String, dynamic>> forgotPassword(String email) {
    return remoteDataSource.forgotPassword(email);
  }

  Future<Map<String, dynamic>> resetPassword({
    required String email,
    required String code,
    required String newPassword,
  }) {
    return remoteDataSource.resetPassword(
      email: email,
      code: code,
      newPassword: newPassword,
    );
  }

  Future<Map<String, dynamic>> requestLoginOtp(String email) {
    return remoteDataSource.requestLoginOtp(email);
  }

  Future<Map<String, dynamic>> verifyLoginOtp({
    required String email,
    required String code,
  }) async {
    final response = await remoteDataSource.verifyLoginOtp(
      email: email,
      code: code,
    );

    final tokens = AuthTokensModel.fromJson(response);

    await tokenStorage.saveTokens(
      accessToken: tokens.accessToken,
      refreshToken: tokens.refreshToken,
    );

    return response;
  }
}
