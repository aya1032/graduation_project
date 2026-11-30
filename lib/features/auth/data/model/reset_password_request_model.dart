class ResetPasswordRequestModel {
  const ResetPasswordRequestModel({
    required this.email,
    required this.resetCode,
    required this.password,
    required this.confirmPassword,
  });

  final String email;
  final String resetCode;
  final String password;
  final String confirmPassword;

  Map<String, dynamic> toJson() => {
        'email': email,
        'resetCode': resetCode,
        'password': password,
        'confirmPassword': confirmPassword,
      };
}