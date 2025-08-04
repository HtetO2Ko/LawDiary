import 'package:law_diary/core/usecase/usecase.dart';
import 'package:law_diary/data/auth/models/changepw_params.dart';
import 'package:dartz/dartz.dart';
import 'package:law_diary/domain/auth/repositories/auth.dart';
import 'package:law_diary/service_locator.dart';

class ChangePwUseCase extends UseCase<Either, ChangePwParams> {
  @override
  Future<Either> call({ChangePwParams? params}) async {
    return await sl<AuthRepository>().changePw(params!);
  }
}
