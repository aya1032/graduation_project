class ApiEndpoints {
  ApiEndpoints._();

  // غيّريه حسب مكان التجربة (شوفي الجدول فوق)
  static const baseUrl = 'http://192.168.1.6:4200'; // IP جهازك إنتي

  // Auth
  static const register = '/api/auth/register';
  static const login = '/api/auth/login';
  static const refreshToken = '/api/auth/refresh-token';
  // Forgot password (OTP)
  static const forgotPassword = '/api/auth/forgot-password';
  static const verifyResetCode = '/api/auth/verify-reset-code';
  static const resetPassword = '/api/auth/reset-password';
  static const userFears = '/api/user/fears';
  static const userProfile = '/api/user/profile';
  static const changePassword = '/api/user/change-password';
  
}
