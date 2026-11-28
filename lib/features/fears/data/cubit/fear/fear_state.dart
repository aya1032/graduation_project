import 'package:equatable/equatable.dart';

abstract class FearState extends Equatable {
  const FearState();

  @override
  List<Object?> get props => [];
}

// البداية: مفيش خوف اتختار
class FearInitial extends FearState {
  const FearInitial();
}

// بيتم حفظ الخوف: نظهر تحميل على الكارت
class FearSaving extends FearState {
  const FearSaving(this.fearId);

  final String fearId; // عشان نعرف أنهي كارت بيحمّل

  @override
  List<Object?> get props => [fearId];
}

// تم الحفظ: ننتقل للصفحة
class FearSaved extends FearState {
  const FearSaved(this.fearId);

  final String fearId;

  @override
  List<Object?> get props => [fearId];
}

// فشل الحفظ: نعرض الرسالة
class FearError extends FearState {
  const FearError(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}