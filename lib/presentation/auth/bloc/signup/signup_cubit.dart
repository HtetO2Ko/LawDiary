import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:law_diary/data/auth/models/signup_req_params.dart';
import 'package:law_diary/domain/auth/usecases/deviceid.dart';
import 'package:law_diary/domain/auth/usecases/signup.dart';
import 'package:law_diary/presentation/auth/bloc/signin/signin_state.dart';
import 'package:law_diary/service_locator.dart';

class SignUpCubit extends Cubit<SignInState> {
  SignUpCubit() : super(PageReload());

  final TextEditingController _nameCtr = TextEditingController();
  TextEditingController? get nameCtr => _nameCtr;
  final TextEditingController _emailCtr = TextEditingController();
  TextEditingController? get emailCtr => _emailCtr;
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
    final result = await sl<SignUpUseCase>().call(
      params: SignUpReqParams(
        email: _emailCtr.text,
        phone: _phoneCtr.text,
        name: _nameCtr.text,
        profile: "",
        password: _passwordCtr.text,
        deviceID: deviceid,
      ),
    );
    return result;
  }
}
