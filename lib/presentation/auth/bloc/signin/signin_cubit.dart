import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:law_diary/data/auth/models/signin_req_params.dart';
import 'package:law_diary/domain/auth/usecases/deviceid.dart';
import 'package:law_diary/domain/auth/usecases/signin.dart';
import 'package:law_diary/presentation/auth/bloc/signin/signin_state.dart';
import 'package:law_diary/service_locator.dart';

class SignInCubit extends Cubit<SignInState> {
  SignInCubit() : super(PageReload());

  final TextEditingController _phoneCtr = TextEditingController();
  TextEditingController? get phoneCtr => _phoneCtr;
  final TextEditingController _passwordCtr = TextEditingController();
  TextEditingController? get passwordCtr => _passwordCtr;

  bool? _isVisibility = true;
  bool? get isVisibility => _isVisibility;

  void changeVisibility() {
    _isVisibility = !_isVisibility!;
    emit(PageReload());
  }

  Future<Either> signIn() async {
    final String deviceid = await sl<DeviceIDUseCase>().call();
    final result = await sl<SignInUseCase>().call(
      params: SigninReqParams(
        deviceID: deviceid,
        phone: _phoneCtr.text,
        password: _passwordCtr.text,
      ),
    );
    return result;
  }
}
