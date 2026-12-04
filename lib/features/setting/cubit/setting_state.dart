import 'package:equatable/equatable.dart';

abstract class ChangePasswordState extends Equatable {
  const ChangePasswordState();
  @override
  List<Object?> get props => [];
}

class ChangePasswordInitial extends ChangePasswordState {
  const ChangePasswordInitial();
}

class ChangePasswordLoading extends ChangePasswordState {
  const ChangePasswordLoading();
}

class ChangePasswordSuccess extends ChangePasswordState {
  const ChangePasswordSuccess();
}

/// currentError: خطأ تحت حقل الحالية، banner: خطأ عام فوق
class ChangePasswordError extends ChangePasswordState {
  const ChangePasswordError({this.currentError, this.banner});

  final String? currentError;
  final String? banner;

  @override
  List<Object?> get props => [currentError, banner];
}