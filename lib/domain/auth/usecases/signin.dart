import 'package:law_diary/core/usecase/usecase.dart';
import 'package:law_diary/data/auth/models/signin_req_params.dart';
import 'package:dartz/dartz.dart';
import 'package:law_diary/domain/auth/repositories/auth.dart';
import 'package:law_diary/service_locator.dart';

class SignInUseCase extends UseCase<Either, SigninReqParams> {
  @override
  Future<Either> call({SigninReqParams? params}) async {
    return await sl<AuthRepository>().signIn(params!);
  }
}
