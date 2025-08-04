import 'dart:convert';
import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:law_diary/common/constants/local_str.dart';
import 'package:law_diary/core/network/storage_utils.dart';
import 'package:law_diary/data/auth/models/changepw_params.dart';
import 'package:law_diary/data/auth/models/signin_req_params.dart';
import 'package:law_diary/data/auth/models/signup_req_params.dart';
import 'package:law_diary/data/auth/sources/auth_api_service.dart';
import 'package:law_diary/domain/auth/repositories/auth.dart';
import 'package:law_diary/service_locator.dart';

class AuthRepositoryImpl extends AuthRepository {
  @override
  Future<Either> signIn(SigninReqParams params) async {
    var data = await sl<AuthApiService>().signIn(params);
    return data.fold((error) {
      return Left(error);
    }, (data) {
      StorageUtils.putString(LocalStr.token, data['token']);
      StorageUtils.putString(LocalStr.refreshToken, data['refreshToken']);
      StorageUtils.putString(LocalStr.userData, jsonEncode(data['user']));
      return Right(data);
    });
  }

  @override
  Future<Either> signUp(SignUpReqParams params) async {
    var data = await sl<AuthApiService>().signUp(params);
    return data.fold((error) {
      return Left(error);
    }, (data) {
      StorageUtils.putString(LocalStr.token, data['token']);
      StorageUtils.putString(LocalStr.refreshToken, data['refreshToken']);
      StorageUtils.putString(LocalStr.userData, jsonEncode(data['user']));
      return Right(data);
    });
  }

  @override
  Future<Either> changePw(ChangePwParams params) async {
    var data = await sl<AuthApiService>().changePw(params);
    return data.fold((error) {
      return Left(error);
    }, (data) {
      StorageUtils.putString(LocalStr.userData, jsonEncode(data['user']));
      return Right(data);
    });
  }

  @override
  Future<bool> isLoggedIn() async {
    String token = StorageUtils.getString(LocalStr.token);
    if (token == '') {
      return false;
    } else {
      return true;
    }
  }

  @override
  Future<String> getToken() async {
    String token = StorageUtils.getString(LocalStr.token);
    return token;
  }

  @override
  Future<Map<String, dynamic>> getUserData() async {
    String data = StorageUtils.getString(LocalStr.userData);
    if (data == '') {
      return {
        "userid": "",
        "name": "",
        "email": "",
        "phone": "",
        "profile": "",
        "password": "",
        "deviceID": "",
        "createdAt": "",
        "updatedAt": ""
      };
    } else {
      Map<String, dynamic> userData = jsonDecode(data);
      return userData;
    }
  }

  @override
  Future<bool> refreshToken() async {
    String userDataasStr = StorageUtils.getString(LocalStr.userData);
    Map<String, dynamic> userData = jsonDecode(userDataasStr);
    String refreshToken = StorageUtils.getString(LocalStr.refreshToken);
    Map<String, dynamic> params = {
      "email": "${userData['email']}",
      "refreshToken": refreshToken,
    };
    var data = await sl<AuthApiService>().refreshToken(params);
    return data.fold((error) {
      return false;
    }, (data) {
      if (data['status'] == "success" &&
          data["message"] == "Access token refreshed successfully") {
        StorageUtils.putString(LocalStr.token, data['token']);
      }
      return true;
    });
  }

  @override
  Future<String> getCurrentDeviceID() async {
    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    String deviceModel = "";
    if (Platform.isAndroid) {
      AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
      deviceModel = androidInfo.id;
    } else if (Platform.isIOS) {
      IosDeviceInfo iOSInfo = await deviceInfo.iosInfo;
      deviceModel = iOSInfo.identifierForVendor ?? "";
    }
    return deviceModel;
  }

  @override
  Future<Map<String, dynamic>> getDeviceIDandExpirationDate() async {
    Map<String, dynamic> returnData = {};
    var data = await sl<AuthApiService>().getdeviceidandexpirationdate();
    data.fold((error) {
      returnData = {};
    }, (data) {
      returnData = data;
    });
    return returnData;
  }
}
