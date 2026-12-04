import 'package:aman_graduation_broject/core/errors/failures.dart';
import 'package:aman_graduation_broject/features/auth/data/model/user_model.dart';
import 'package:dartz/dartz.dart';


abstract class ProfileRepository {
  Future<Either<Failure, UserModel>> getProfile();
}