import 'package:aman_graduation_broject/features/assestments/data/cubit/parent_question_state.dart';
import 'package:aman_graduation_broject/features/assestments/data/repositories/assestment_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


class ParentQuestionnaireCubit extends Cubit<ParentQuestionnaireState> {
  ParentQuestionnaireCubit(this._repository)
      : super(const QuestionnaireLoading());

  final AssessmentRepository _repository;

  Future<void> load() async {
    emit(const QuestionnaireLoading());
    final result = await _repository.getParentQuestions();
    if (isClosed) return;
    result.fold(
      (f) => emit(QuestionnaireError(f.message)),
      (q) => emit(QuestionnaireInProgress(questions: q, index: 0, answers: const {})),
    );
  }

  /// اختيار إجابة، وبعدها ننتقل تلقائياً للسؤال التالي
  void answer(int value) {
    final s = state;
    if (s is! QuestionnaireInProgress) return;

    final answers = {...s.answers, s.current.id: value};
    final isLast = s.index == s.questions.length - 1;

    emit(isLast
        ? QuestionnaireCompleted(answers)
        : QuestionnaireInProgress(
            questions: s.questions, index: s.index + 1, answers: answers));
  }

  /// رجوع للسؤال السابق (الإجابات محفوظة)
  bool back() {
    final s = state;
    if (s is QuestionnaireInProgress && s.index > 0) {
      emit(QuestionnaireInProgress(
          questions: s.questions, index: s.index - 1, answers: s.answers));
      return true;
    }
    return false; // أول سؤال: نخرج من الشاشة
  }
}