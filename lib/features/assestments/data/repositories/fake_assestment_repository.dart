import 'package:aman_graduation_broject/core/errors/failures.dart';
import 'package:aman_graduation_broject/features/assestments/data/models/question_model.dart';
import 'package:aman_graduation_broject/features/assestments/data/repositories/assestment_repository.dart';
import 'package:dartz/dartz.dart';


class FakeAssessmentRepository implements AssessmentRepository {
  static const _options = [
    AnswerOption(label: 'مطلقاً', value: 0),
    AnswerOption(label: 'بعض الشيء', value: 1),
    AnswerOption(label: 'جداً', value: 2),
  ];

  @override
  Future<Either<Failure, List<QuestionModel>>> getParentQuestions() async {
    await Future.delayed(const Duration(milliseconds: 500));
    // أسئلة تجريبية فقط. الحقيقية (18) من الباك
    return Right(List.generate(
      18,
      (i) => QuestionModel(
        id: 'p${i + 1}',
        text: 'سؤال تجريبي رقم ${i + 1} (نص الـ PDF يأتي من الباك)',
        options: _options,
      ),
    ));
  }
}