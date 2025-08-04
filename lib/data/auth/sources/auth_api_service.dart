import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:law_diary/common/constants/api_url.dart';
import 'package:law_diary/core/network/dio_client.dart';
import 'package:law_diary/data/auth/models/changepw_params.dart';
import 'package:law_diary/data/auth/models/signin_req_params.dart';
import 'package:law_diary/data/auth/models/signup_req_params.dart';
import 'package:law_diary/domain/auth/usecases/userdata.dart';
import 'package:law_diary/service_locator.dart';

abstract class AuthApiService {
  Future<Either> signIn(SigninReqParams params);
  Future<Either> signUp(SignUpReqParams params);
  Future<Either> getdeviceidandexpirationdate();
  Future<Either> changePw(ChangePwParams params);
  Future<Either> refreshToken(Map<String, dynamic> params);
}

class AuthApiServiceImpl extends AuthApiService {
  @override
  Future<Either> signIn(SigninReqParams params) async {
    try {
      var response = await sl<DioClient>().post(
        ApiUrl.signIn,
        data: params.toMap(),
      );

      return Right(response.data);
    } on DioException catch (e) {
      return Left(e.response!.data['message']);
    }
  }

  @override
  Future<Either> signUp(SignUpReqParams params) async {
    try {
      var response = await sl<DioClient>().post(
        ApiUrl.signUp,
        data: params.toMap(),
      );

      return Right(response.data);
    } on DioException catch (e) {
      return Left(e.response!.data['message']);
    }
  }

  @override
  Future<Either> getdeviceidandexpirationdate() async {
    final Map<String, dynamic> userData = await sl<UserDataUseCase>().call();

    try {
      var response = await sl<DioClient>().get(
        ApiUrl.getdeviceidandexpirationdate + userData['userid'],
      );

      return Right(response.data);
    } on DioException catch (e) {
      return Left(e.response!.data['message']);
    }
  }

  @override
  Future<Either> changePw(ChangePwParams params) async {
    try {
      var response = await sl<DioClient>().post(
        ApiUrl.changePW,
        data: params.toMap(),
      );
      return Right(response.data);
    } on DioException catch (e) {
      return Left(e.response!.data['message']);
    }
  }

  @override
  Future<Either> refreshToken(Map<String, dynamic> params) async {
    try {
      var response = await sl<DioClient>().post(
        ApiUrl.refreshToken,
        data: params,
      );
      return Right(response.data);
    } on DioException catch (e) {
      return Left(e.response!.data['message']);
    }
  }
}
