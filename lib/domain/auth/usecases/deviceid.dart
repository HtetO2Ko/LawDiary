import 'package:law_diary/core/usecase/usecase.dart';
import 'package:law_diary/domain/auth/repositories/auth.dart';
import 'package:law_diary/service_locator.dart';

class DeviceIDUseCase extends UseCase<String, dynamic> {
  @override
  Future<String> call({params}) async {
    return await sl<AuthRepository>().getCurrentDeviceID();
  }
}

class CheckDeviceIDUseCase extends UseCase<Map<String,dynamic>, dynamic> {
  @override
  Future<Map<String, dynamic>> call({params}) async {
    return await sl<AuthRepository>().getDeviceIDandExpirationDate();
  }
}
