import 'package:dartz/dartz.dart';
import 'package:law_diary/data/auth/models/changepw_params.dart';
import 'package:law_diary/data/auth/models/signin_req_params.dart';
import 'package:law_diary/data/auth/models/signup_req_params.dart';

abstract class AuthRepository {
  Future<Either> signIn(SigninReqParams params);
  Future<Either> signUp(SignUpReqParams params);
  Future<Either> changePw(ChangePwParams params);
  Future<String> getToken();
  Future<bool> refreshToken();
  Future<bool> isLoggedIn();
  Future<Map<String, dynamic>> getUserData();
  Future<String> getCurrentDeviceID();
  Future<Map<String, dynamic>> getDeviceIDandExpirationDate();
}
