import '../../../../core/constants/api_constants.dart';
import '../../../../core/network/api_service.dart';
import '../../../../core/network/api_exception.dart';
import '../models/login_request_model.dart';
import '../models/register_request_model.dart';

class AuthRemoteDataSource {
  final ApiService apiService;

  AuthRemoteDataSource(this.apiService);

  Map<String, dynamic> _parseResponse(dynamic response) {
    if (response is! Map) {
      throw const ApiExceptions(detail: 'Invalid server response');
    }

    return Map<String, dynamic>.from(response);
  }

  // Login
  Future<Map<String, dynamic>> login(LoginRequestModel request) async {
    final response = await apiService.post(
      ApiConstants.login,
      request.toJson(),
    );

    return _parseResponse(response);
  }

  // Register
  Future<Map<String, dynamic>> register(RegisterRequestModel request) async {
    final response = await apiService.post(
      ApiConstants.register,
      request.toJson(),
    );

    return _parseResponse(response);
  }

  // Refresh Token
  Future<Map<String, dynamic>> refresh(String refreshToken) async {
    final response = await apiService.post(ApiConstants.refresh, {
      'refreshToken': refreshToken,
    });

    return _parseResponse(response);
  }

  // Logout
  Future<Map<String, dynamic>> logout(String refreshToken) async {
    final response = await apiService.post(ApiConstants.logout, {
      'refreshToken': refreshToken,
    });

    return _parseResponse(response);
  }

  // Current User
  Future<Map<String, dynamic>> getCurrentUser() async {
    final response = await apiService.get(ApiConstants.me);

    return _parseResponse(response);
  }

  // Send Email Verification OTP
  Future<Map<String, dynamic>> sendVerificationOtp(String email) async {
    final response = await apiService.post(ApiConstants.sendVerificationOtp, {
      'email': email,
    });

    return _parseResponse(response);
  }

  // Verify Email OTP
  Future<Map<String, dynamic>> verifyEmailOtp({
    required String email,
    required String code,
  }) async {
    final response = await apiService.post(ApiConstants.verifyEmailOtp, {
      'email': email,
      'code': code,
    });

    return _parseResponse(response);
  }

  // Forgot Password
  Future<Map<String, dynamic>> forgotPassword(String email) async {
    final response = await apiService.post(ApiConstants.forgotPassword, {
      'email': email,
    });

    return _parseResponse(response);
  }

  // Reset Password
  Future<Map<String, dynamic>> resetPassword({
    required String email,
    required String code,
    required String newPassword,
  }) async {
    final response = await apiService.post(ApiConstants.resetPassword, {
      'email': email,
      'code': code,
      'newPassword': newPassword,
    });

    return _parseResponse(response);
  }

  // Request Passwordless Login OTP
  Future<Map<String, dynamic>> requestLoginOtp(String email) async {
    final response = await apiService.post(ApiConstants.loginOtpRequest, {
      'email': email,
    });

    return _parseResponse(response);
  }

  // Verify Passwordless Login OTP
  Future<Map<String, dynamic>> verifyLoginOtp({
    required String email,
    required String code,
  }) async {
    final response = await apiService.post(ApiConstants.loginOtpVerify, {
      'email': email,
      'code': code,
    });

    return _parseResponse(response);
  }
}
