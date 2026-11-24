class ApiEndpoints {
  ApiEndpoints._();

  // غيّريه حسب مكان التجربة (شوفي الجدول فوق)
  static const baseUrl = 'http://192.168.1.6:4200'; // IP جهازك إنتي

  // Auth
  static const register = '/api/auth/register';
  static const login = '/api/auth/login';
}