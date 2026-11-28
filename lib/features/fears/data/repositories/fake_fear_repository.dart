import 'package:aman_graduation_broject/core/errors/failures.dart';
import 'package:aman_graduation_broject/features/fears/data/repositories/fear_repositories.dart';
import 'package:dartz/dartz.dart';




class FakeFearRepository implements FearRepository {
  @override
  Future<Either<Failure, Unit>> selectFear(String fearId) async {
    // نحاكي وقت الاتصال بالباك
    await Future.delayed(const Duration(milliseconds: 600));

    // حالة فشل للتجربة: أي خوف غير الظلام لسه مش متاح
    if (fearId != 'darkness') {
      return const Left(ServerFailure('هذا الخوف غير متاح حالياً'));
    }

    return const Right(unit);
  }
}