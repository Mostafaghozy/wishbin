import '../datasources/auth_remote_datasource.dart';
import '../models/login_request_model.dart';
import '../models/register_request_model.dart';

class AuthRepositoryImpl {
  final AuthRemoteDataSource remoteDataSource;

  AuthRepositoryImpl(this.remoteDataSource);

  // Login
  Future<Map<String, dynamic>> login(LoginRequestModel request) async {
    return await remoteDataSource.login(request);
  }

  // Register
  Future<Map<String, dynamic>> register(RegisterRequestModel request) async {
    return await remoteDataSource.register(request);
  }

  // Refresh Token
  Future<Map<String, dynamic>> refresh(String refreshToken) async {
    return await remoteDataSource.refresh(refreshToken);
  }

  // Logout
  Future<Map<String, dynamic>> logout(String refreshToken) async {
    return await remoteDataSource.logout(refreshToken);
  }

  // Current User
  Future<Map<String, dynamic>> getCurrentUser() async {
    return await remoteDataSource.getCurrentUser();
  }

  // Send Email Verification OTP
  Future<Map<String, dynamic>> sendVerificationOtp(String email) async {
    return await remoteDataSource.sendVerificationOtp(email);
  }

  // Verify Email OTP
  Future<Map<String, dynamic>> verifyEmailOtp({
    required String email,
    required String code,
  }) async {
    return await remoteDataSource.verifyEmailOtp(email: email, code: code);
  }

  // Forgot Password
  Future<Map<String, dynamic>> forgotPassword(String email) async {
    return await remoteDataSource.forgotPassword(email);
  }

  // Reset Password
  Future<Map<String, dynamic>> resetPassword({
    required String email,
    required String code,
    required String newPassword,
  }) async {
    return await remoteDataSource.resetPassword(
      email: email,
      code: code,
      newPassword: newPassword,
    );
  }

  // Request Login OTP
  Future<Map<String, dynamic>> requestLoginOtp(String email) async {
    return await remoteDataSource.requestLoginOtp(email);
  }

  // Verify Login OTP
  Future<Map<String, dynamic>> verifyLoginOtp({
    required String email,
    required String code,
  }) async {
    return await remoteDataSource.verifyLoginOtp(email: email, code: code);
  }
}
