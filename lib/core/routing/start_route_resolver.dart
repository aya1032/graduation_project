import 'package:aman_graduation_broject/features/profile/data/data_source/profile_remote_data_source.dart';


class StartRouteResolver {
  /// الأم تدخل على الرئيسية دايماً (فيها التابات)
  Future<String> resolve() async => '/home';
}