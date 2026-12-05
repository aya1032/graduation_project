import 'package:aman_graduation_broject/features/assestments/data/models/question_model.dart';
import 'package:equatable/equatable.dart';


abstract class ParentQuestionnaireState extends Equatable {
  const ParentQuestionnaireState();
  @override
  List<Object?> get props => [];
}

class QuestionnaireLoading extends ParentQuestionnaireState {
  const QuestionnaireLoading();
}

class QuestionnaireError extends ParentQuestionnaireState {
  const QuestionnaireError(this.message);
  final String message;
  @override
  List<Object?> get props => [message];
}

class QuestionnaireInProgress extends ParentQuestionnaireState {
  const QuestionnaireInProgress({
    required this.questions,
    required this.index,
    required this.answers,
  });

  final List<QuestionModel> questions;
  final int index;
  final Map<String, int> answers; // questionId -> value

  QuestionModel get current => questions[index];
  int? get currentAnswer => answers[current.id];

  @override
  List<Object?> get props => [questions, index, answers];
}

class QuestionnaireCompleted extends ParentQuestionnaireState {
  const QuestionnaireCompleted(this.answers);
  final Map<String, int> answers;
  @override
  List<Object?> get props => [answers];
}