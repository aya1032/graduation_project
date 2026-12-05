import 'package:aman_graduation_broject/core/errors/failures.dart';
import 'package:aman_graduation_broject/features/assestments/data/models/question_model.dart';
import 'package:dartz/dartz.dart';


abstract class AssessmentRepository {
  Future<Either<Failure, List<QuestionModel>>> getParentQuestions();
}