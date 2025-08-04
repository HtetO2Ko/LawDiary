import 'package:law_diary/core/usecase/usecase.dart';
import 'package:law_diary/domain/auth/repositories/auth.dart';
import 'package:law_diary/service_locator.dart';

class UserDataUseCase extends UseCase<Map<String, dynamic>, dynamic> {
  @override
  Future<Map<String, dynamic>> call({params}) async {
    return await sl<AuthRepository>().getUserData();
  }
}
