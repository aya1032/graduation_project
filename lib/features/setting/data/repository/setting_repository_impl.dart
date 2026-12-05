import 'package:aman_graduation_broject/core/errors/failures.dart';
import 'package:aman_graduation_broject/features/setting/data/data_source/setting_remote_data_source.dart';
import 'package:aman_graduation_broject/features/setting/data/models/change_password_request_model.dart';
import 'package:aman_graduation_broject/features/setting/data/models/update_profile_request_model.dart';
import 'package:aman_graduation_broject/features/setting/data/repository/setting_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';



class SettingsRepositoryImpl implements SettingsRepository {
  SettingsRepositoryImpl(this._remote);

  final SettingsRemoteDataSource _remote;

  @override
  Future<Either<Failure, Unit>> changePassword(
      ChangePasswordRequestModel request) async {
    try {
      await _remote.changePassword(request);
      return const Right(unit);
    } on DioException catch (e) {
      return Left(Failure.fromDio(e));
    } catch (_) {
      return const Left(UnknownFailure());
    }
  }

  @override
Future<Either<Failure, Unit>> updateProfile(
    UpdateProfileRequestModel request) async {
  try {
    await _remote.updateProfile(request);
    return const Right(unit);
  } on DioException catch (e) {
    return Left(Failure.fromDio(e));
  } catch (_) {
    return const Left(UnknownFailure());
  }
}
}