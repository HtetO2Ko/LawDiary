import 'package:law_diary/core/usecase/usecase.dart';
import 'package:law_diary/domain/auth/repositories/auth.dart';
import 'package:law_diary/service_locator.dart';

class TokenUseCase extends UseCase<String, dynamic> {
  @override
  Future<String> call({params}) async {
    return await sl<AuthRepository>().getToken();
  }
}
