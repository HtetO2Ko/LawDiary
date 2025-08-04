import 'package:law_diary/core/usecase/usecase.dart';
import 'package:law_diary/domain/auth/repositories/auth.dart';
import 'package:law_diary/service_locator.dart';

class IsLoggedInUseCase extends UseCase<bool, dynamic> {
  @override
  Future<bool> call({params}) async {
    return await sl<AuthRepository>().isLoggedIn();
  }
}
