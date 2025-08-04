import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:law_diary/data/auth/models/changepw_params.dart';
import 'package:law_diary/domain/auth/usecases/changepw.dart';
import 'package:law_diary/domain/auth/usecases/userdata.dart';
import 'package:law_diary/presentation/auth/bloc/changepw/changepw_state.dart';
import 'package:law_diary/service_locator.dart';

class ChangePWCubit extends Cubit<ChangePWState> {
  ChangePWCubit() : super(Initital());

  final TextEditingController _oldPswCtr = TextEditingController();
  final TextEditingController _newPswCtr = TextEditingController();
  final TextEditingController _confirmPswCtr = TextEditingController();
  TextEditingController get oldPswCtr => _oldPswCtr;
  TextEditingController get newPswCtr => _newPswCtr;
  TextEditingController get confirmPswCtr => _confirmPswCtr;

  bool? _isOldVisibility = true;
  bool? get isOldVisibility => _isOldVisibility;

  bool? _isNewVisibility = true;
  bool? get isNewVisibility => _isNewVisibility;

  bool? _isConfirmVisibility = true;
  bool? get isConfirmVisibility => _isConfirmVisibility;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  void changeOldVisibility() {
    _isOldVisibility = !_isOldVisibility!;
    emit(PageReload());
  }

  void changeNewVisibility() {
    _isNewVisibility = !_isNewVisibility!;
    emit(PageReload());
  }

  void changeConfirmVisibility() {
    _isConfirmVisibility = !_isConfirmVisibility!;
    emit(PageReload());
  }

  void changePw() async {
    if (_oldPswCtr.text.isEmpty) {
      emit(ChangePwError(errorMessage: "old-psw-req"));
      return;
    } else if (_newPswCtr.text.isEmpty) {
      emit(ChangePwError(errorMessage: "new-psw-req"));
      return;
    } else if (_confirmPswCtr.text.isEmpty) {
      emit(ChangePwError(errorMessage: "confirm-psw-req"));
      return;
    } else if (_newPswCtr.text != _confirmPswCtr.text) {
      emit(ChangePwError(errorMessage: "new-confirm-must-same"));
      return;
    }

    _isLoading = true;
    emit(PageReload());

    try {
      final Map<String, dynamic> userData = await sl<UserDataUseCase>().call();

      var returnedData = await sl<ChangePwUseCase>().call(
        params: ChangePwParams(
          email: userData['email'],
          oldPassword: _oldPswCtr.text,
          newPasssowrd: _newPswCtr.text,
        ),
      );

      returnedData.fold((error) {
        emit(ChangePwError(errorMessage: error));
      }, (data) {
        emit(ChangePwSuccess());
      });
    } catch (e) {
      emit(ChangePwError(
          errorMessage: "Failed to change password. Please try again."));
    }
  }
}
