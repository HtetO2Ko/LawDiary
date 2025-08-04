import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:law_diary/domain/auth/usecases/userdata.dart';
import 'package:law_diary/presentation/drawer/bloc/drawer_state.dart';
import 'package:law_diary/service_locator.dart';

class DrawerCubit extends Cubit<DrawerState> {
  DrawerCubit(BuildContext context)
      : super(Lang(currentLang: context.locale.toString()));

  void changeLanguage(String langCode, BuildContext context) {
    emit(Lang(currentLang: langCode));
    context.setLocale(Locale(langCode));
  }

  Future<Map<String, dynamic>> getUserData() async {
    final Map<String, dynamic> userData = await sl<UserDataUseCase>().call();
    return userData;
  }
}
