// ignore_for_file: use_build_context_synchronously

import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:law_diary/common/helper/navigation/app_navigation.dart';
import 'package:law_diary/common/utils/date_formatter.dart';
import 'package:law_diary/common/widgets/dialogs/sign_out_dialog.dart';
import 'package:law_diary/core/network/storage_utils.dart';
import 'package:law_diary/data/dairies/models/diary_list_filter.dart';
import 'package:law_diary/domain/auth/usecases/deviceid.dart';
import 'package:law_diary/domain/auth/usecases/userdata.dart';
import 'package:law_diary/domain/diary/usecases/get_diary_list.dart';
import 'package:law_diary/presentation/auth/pages/signin.dart';
import 'package:law_diary/presentation/diary/bloc/diary/diary_list_state.dart';
import 'package:law_diary/presentation/diary/pages/add_edit_diary.dart';
import 'package:law_diary/presentation/note/pages/note.dart';
import 'package:law_diary/service_locator.dart';

class DiaryListCubit extends Cubit<DiaryListState> {
  DiaryListCubit() : super(DiaryListLoading());

  DateTime? _selectedDate = DateTime.now();
  DateTime? get selectedDate => _selectedDate;
  int _dayLefts = 0;
  int get dayLefts => _dayLefts;

  signOutDialog(BuildContext context) {
    return showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => SignOutDialog(
        needCancel: false,
        signOutText: 'another-device-come',
        onConfirm: () {
          StorageUtils.clrAll();
          AppNavigator.pushAndRemove(context, SignInPage());
        },
      ),
    );
  }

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

  void checkDeviceID(BuildContext context) async {
    bool isSame = false;
    final Map<String, dynamic> data = await sl<CheckDeviceIDUseCase>().call();
    final deviceID = await getCurrentDeviceID();
    if (data['deviceID'] == deviceID) {
      isSame = true;
    } else {
      isSame = false;
    }
    _dayLefts = data["expirationLeftDays"] ?? 0;
    if (state is DiaryListLoaded) {
      emit((state as DiaryListLoaded).copyWith(dayLefts: dayLefts));
    } else {
      emit(DiaryListLoaded(diaryList: [], dayLefts: dayLefts)); // fallback
    }
    if (_dayLefts <= 0) {
    } else {
      if (isSame) {
        getDiaryList();
      } else {
        signOutDialog(context);
      }
    }
  }

  Future<void> getDiaryList() async {
    // var returnedData = await sl<GetDiaryListUseCase>().call();
    final Map<String, dynamic> userData = await sl<UserDataUseCase>().call();
    var returnedData = await sl<GetDiaryListFilterUseCase>().call(
      params: DiaryListFilter(
        userid: userData['userid'] ?? '',
        appointment: DateFormatter.formatYYYYMMDD(_selectedDate!),
      ),
    );
    returnedData.fold((error) {
      emit(FailureLoadDiaryList(errorMessage: error));
    }, (data) {
      emit(DiaryListLoaded(
        diaryList: data,
        dayLefts:
            state is DiaryListLoaded ? (state as DiaryListLoaded).dayLefts : 0,
      ));
    });
  }

  void gotoNote(BuildContext context,
      {required Map<String, dynamic> editNote}) async {
    // type 1 => todo
    // type 2 => action
    // type 3 => doc file
    var note = await AppNavigator.push(
      context,
      Note(
        editNote: editNote,
        readOnly: true,
      ),
    );
    if (note != "null") {}
    var currentState = state;
    if (currentState is DiaryListLoaded) {
      emit(DiaryListLoaded(
        diaryList: currentState.diaryList,
        dayLefts:
            state is DiaryListLoaded ? (state as DiaryListLoaded).dayLefts : 0,
      ));
    }
  }

  void changeDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
    if (picked != null && picked != _selectedDate) {
      _selectedDate = picked;
      emit(DiaryListLoading());
      final Map<String, dynamic> userData = await sl<UserDataUseCase>().call();
      var returnedData = await sl<GetDiaryListFilterUseCase>().call(
        params: DiaryListFilter(
          userid: userData['userid'] ?? '',
          appointment: DateFormatter.formatYYYYMMDD(_selectedDate!),
        ),
      );
      returnedData.fold((error) {
        emit(FailureLoadDiaryList(errorMessage: error));
      }, (data) {
        emit(DiaryListLoaded(diaryList: data));
      });
    }
  }

  void gotoDiary(BuildContext context) async {
    var success = await AppNavigator.push(context, AddEditDiaryPage());
    if (success != "null") {
      getDiaryList();
    }
  }
}
