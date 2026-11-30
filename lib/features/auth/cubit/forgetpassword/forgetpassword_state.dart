import 'package:equatable/equatable.dart';

abstract class ForgotPasswordState extends Equatable {
  const ForgotPasswordState();

  @override
  List<Object?> get props => [];
}

class ForgotPasswordInitial extends ForgotPasswordState {
  const ForgotPasswordInitial();
}

class ForgotPasswordLoading extends ForgotPasswordState {
  const ForgotPasswordLoading();
}

// الخطوة 1 نجحت: ننتقل لشاشة الكود
class ForgotPasswordCodeSent extends ForgotPasswordState {
  const ForgotPasswordCodeSent();
}

// أُعيد إرسال الكود (نفس الشاشة، نبدأ العدّاد من جديد)
class ForgotPasswordCodeResent extends ForgotPasswordState {
  const ForgotPasswordCodeResent();
}

// الخطوة 2 نجحت: ننتقل لشاشة الباسورد الجديد
class ForgotPasswordCodeVerified extends ForgotPasswordState {
  const ForgotPasswordCodeVerified();
}

// الخطوة 3 نجحت: تم تغيير كلمة المرور
class ForgotPasswordSuccess extends ForgotPasswordState {
  const ForgotPasswordSuccess();
}

class ForgotPasswordError extends ForgotPasswordState {
  const ForgotPasswordError(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}