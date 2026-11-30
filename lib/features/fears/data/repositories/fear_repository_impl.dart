import 'package:aman_graduation_broject/core/errors/failures.dart';
import 'package:aman_graduation_broject/features/fears/data/data_source/fear_remote_data_source.dart';
import 'package:aman_graduation_broject/features/fears/data/repositories/fear_repositories.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';



class FearRepositoryImpl implements FearRepository {
  FearRepositoryImpl(this._remote);

  final FearRemoteDataSource _remote;

  @override
  Future<Either<Failure, Unit>> selectFear(String fearId) async {
    try {
      await _remote.saveSelectedFears([fearId]);
      return const Right(unit);
    } on DioException catch (e) {
      return Left(Failure.fromDio(e));
    } catch (_) {
      return const Left(UnknownFailure());
    }
  }
}