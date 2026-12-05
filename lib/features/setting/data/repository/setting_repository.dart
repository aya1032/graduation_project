import 'package:aman_graduation_broject/core/errors/failures.dart';
import 'package:aman_graduation_broject/features/setting/data/models/change_password_request_model.dart';
import 'package:aman_graduation_broject/features/setting/data/models/update_profile_request_model.dart';
import 'package:dartz/dartz.dart';



abstract class SettingsRepository {
  Future<Either<Failure, Unit>> changePassword(
      ChangePasswordRequestModel request);

      Future<Either<Failure, Unit>> updateProfile(
    UpdateProfileRequestModel request);
}