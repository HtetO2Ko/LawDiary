import 'package:law_diary/core/usecase/usecase.dart';
import 'package:dartz/dartz.dart';
import 'package:law_diary/data/auth/models/signup_req_params.dart';
import 'package:law_diary/domain/auth/repositories/auth.dart';
import 'package:law_diary/service_locator.dart';

class SignUpUseCase extends UseCase<Either, SignUpReqParams> {
  @override
  Future<Either> call({SignUpReqParams? params}) async {
    return await sl<AuthRepository>().signUp(params!);
  }
}
