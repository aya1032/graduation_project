class VerifyResetCodeRequestModel {
  const VerifyResetCodeRequestModel({
    required this.email,
    required this.resetCode,
  });

  final String email;
  final String resetCode; // 6 أرقام، بنخليه String عشان الأصفار في الأول

  // أسماء الحقول (keys) مطابقة للباك
  Map<String, dynamic> toJson() => {
        'email': email,
        'resetCode': resetCode,
      };
}