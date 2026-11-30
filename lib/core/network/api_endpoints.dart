class ApiEndpoints {
  ApiEndpoints._();

  // غيّريه حسب مكان التجربة (شوفي الجدول فوق)
  static const baseUrl = 'http://192.168.1.6:4200'; // IP جهازك إنتي

  // Auth
  static const register = '/api/auth/register';
  static const login = '/api/auth/login';
  // Forgot password (OTP)
  static const forgotPassword = '/api/auth/forgot-password';
  static const verifyResetCode = '/api/auth/verify-reset-code';
  static const resetPassword = '/api/auth/reset-password';
  
}
