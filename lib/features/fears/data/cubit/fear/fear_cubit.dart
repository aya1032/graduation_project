import 'package:aman_graduation_broject/features/fears/data/repositories/fear_repositories.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'fear_state.dart';

class FearCubit extends Cubit<FearState> {
  FearCubit(this._repository) : super(const FearInitial());

  final FearRepository _repository;

  Future<void> selectFear(String fearId) async {
    // نمنع الضغط المتكرر أثناء الحفظ
    if (state is FearSaving) return;

    emit(FearSaving(fearId));

    final result = await _repository.selectFear(fearId);

    if (isClosed) return;

    result.fold(
      (failure) => emit(FearError(failure.message)),
      (_) => emit(FearSaved(fearId)),
    );
  }
  void reset() => emit(const FearInitial());
}