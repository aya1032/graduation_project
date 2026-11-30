import 'package:aman_graduation_broject/features/fears/data/data_source/profile_remote_data_source.dart';


class StartRouteResolver {
  StartRouteResolver(this._profile);

  final ProfileRemoteDataSource _profile;

  /// بيحدد الشاشة بعد الدخول. لو حصل أي خطأ بنرجع لاختيار الخوف
  Future<String> resolve() async {
    try {
      final fears = await _profile.getSelectedFears();
      if (fears.isEmpty) return '/fear-selection';
      return '/fear-home/${fears.first}';
    } catch (_) {
      return '/fear-selection';
    }
  }
}