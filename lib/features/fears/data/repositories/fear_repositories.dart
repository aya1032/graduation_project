import 'package:aman_graduation_broject/core/errors/failures.dart';
import 'package:dartz/dartz.dart';



abstract class FearRepository {
  /// حفظ الخوف المختار للطفل (بينجح من غير ما يرجّع بيانات)
  Future<Either<Failure, Unit>> selectFear(String fearId);
}