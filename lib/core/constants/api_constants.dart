class ApiConstants {
  ApiConstants._();

  static const String baseUrl =
      'https://4f5z3mzw-4000.euw.devtunnels.ms/api/v1/';

  static const Duration connectionTimeout = Duration(seconds: 30);

  static const Duration receiveTimeout = Duration(seconds: 30);

  // Authentication
  static const String login = 'auth/login';
  static const String register = 'auth/register';
  static const String refresh = 'auth/refresh';
  static const String logout = 'auth/logout';
  static const String me = 'auth/me';

  static const String sendVerificationOtp = 'auth/send-verification-otp';

  static const String verifyEmailOtp = 'auth/verify-email-otp';

  static const String forgotPassword = 'auth/forgot-password';

  static const String resetPassword = 'auth/reset-password';

  static const String loginOtpRequest = 'auth/login-otp/request';

  static const String loginOtpVerify = 'auth/login-otp/verify';

  static const String googleOAuth = 'auth/oauth/google';
}
