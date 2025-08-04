import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:law_diary/common/constants/diary_date_type.dart';
import 'package:law_diary/common/helper/navigation/app_navigation.dart';
import 'package:law_diary/common/utils/date_formatter.dart';
import 'package:law_diary/data/dairies/models/create_diary.dart';
import 'package:law_diary/data/dairies/models/update_diary.dart';
import 'package:law_diary/domain/auth/usecases/userdata.dart';
import 'package:law_diary/domain/diary/entities/diary.dart';
import 'package:law_diary/domain/diary/usecases/create_update_diary.dart';
import 'package:law_diary/presentation/diary/bloc/add_edit_diary/add_edit_diary_state.dart';
import 'package:law_diary/presentation/note/pages/note.dart';
import 'package:law_diary/service_locator.dart';

class AddEditDiaryCubit extends Cubit<AddEditDiaryState> {
  AddEditDiaryCubit() : super(AddEditDiaryInitial());

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  bool _isEditing = false;
  DateTime? _previousDate = DateTime.now();
  final TextEditingController _caseNoCtr = TextEditingController();
  final TextEditingController _caseTypeCtr = TextEditingController();
  final TextEditingController _clientCtr = TextEditingController();
  Map<String, dynamic> _todo = {};
  Map<String, dynamic> _preaction = {};
  Map<String, dynamic> _action = {};
  Map<String, dynamic> _caseDocFile = {};
  DateTime? _nextDate = DateTime.now();
  int _status = 1;

  bool get isEditing => _isEditing;
  DateTime? get previousDate => _previousDate;
  TextEditingController get caseNoCtr => _caseNoCtr;
  TextEditingController get caseTypeCtr => _caseTypeCtr;
  TextEditingController get clientCtr => _clientCtr;
  Map<String, dynamic> get todo => _todo;
  Map<String, dynamic> get preaction => _preaction;
  Map<String, dynamic> get action => _action;
  Map<String, dynamic> get caseDocFile => _caseDocFile;
  DateTime? get nextDate => _nextDate;
  int? get status => _status;

  DiaryEntity? _editData;

  void init(DiaryEntity? editData) {
    if (editData != null) {
      _editData = editData;
      _isEditing = true;
      _previousDate = editData.previousdate;
      _caseNoCtr.text = editData.causenum ?? "";
      _caseTypeCtr.text = editData.casetype ?? "";
      _clientCtr.text = editData.clientname ?? "";
      _todo = editData.todo;
      _preaction = editData.action;
      _caseDocFile = editData.casedocfile;
      _nextDate = editData.appointment;
      _status = editData.status ?? 1;
    }
    emit(AddEditDiaryLoaded());
  }

  void changeDate(BuildContext context, DiaryDateType type) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: type == DiaryDateType.previous
          ? _previousDate ?? DateTime.now()
          : type == DiaryDateType.next
              ? _nextDate ?? DateTime.now()
              : DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
    if (picked != null) {
      if (type == DiaryDateType.previous) {
        _previousDate = picked;
      } else if (type == DiaryDateType.next) {
        _nextDate = picked;
      }
      emit(AddEditDiaryLoaded());
    }
  }

  void gotoNote(BuildContext context, {required int type}) async {
    // type 1 => todo
    // type 2 => action
    // type 3 => doc file
    var note = await AppNavigator.push(
      context,
      Note(
        editNote: type == 1
            ? _todo
            : type == 2
                ? _action
                : _caseDocFile,
      ),
    );
    if (note != "null") {
      Map<String, dynamic> list = jsonDecode(note);
      if (type == 1) {
        _todo = list;
      } else if (type == 2) {
        _action = list;
      } else {
        _caseDocFile = list;
      }
    }
    emit(AddEditDiaryLoaded());
  }

  void changeRadio(int value) {
    _status = value;
    emit(AddEditDiaryLoaded());
  }

  Future<void> saveDiary() async {
    if (_caseNoCtr.text.isEmpty) {
      emit(AddEditDiaryError("caseno_can_not_blank"));
      return;
    } else if (_caseTypeCtr.text.isEmpty) {
      emit(AddEditDiaryError("casetype_can_not_blank"));
      return;
    } else if (_clientCtr.text.isEmpty) {
      emit(AddEditDiaryError("client_can_not_blank"));
      return;
    } else if (_todo.isEmpty) {
      emit(AddEditDiaryError("todo_can_not_blank"));
      return;
    } else if (_action.isEmpty) {
      emit(AddEditDiaryError("action_can_not_blank"));
      return;
    } else if (_caseDocFile.isEmpty) {
      emit(AddEditDiaryError("casedocfile_can_not_blank"));
      return;
    }

    _isLoading = true;
    emit(AddEditDiaryLoading());

    try {
      final Map<String, dynamic> userData = await sl<UserDataUseCase>().call();
      var returnedData;

      if (_editData == null) {
        returnedData = await sl<CreateDiaryUseCase>().call(
          params: CreateDiaryParams(
            userid: userData['userid'],
            previousdate: DateFormatter.formatYYYYMMDD(previousDate!),
            causenum: _caseNoCtr.text,
            casetype: _caseTypeCtr.text,
            clientname: _clientCtr.text,
            todo: todo,
            action: action,
            casedocfile: caseDocFile,
            appointment: DateFormatter.formatYYYYMMDD(nextDate!),
          ),
        );
      } else {
        returnedData = await sl<UpdateDiaryUseCase>().call(
          params: UpdateDiaryParams(
            diaryid: _editData!.diaryid ?? '',
            userid: userData['userid'],
            previousdate: DateFormatter.formatYYYYMMDD(previousDate!),
            causenum: _caseNoCtr.text,
            casetype: _caseTypeCtr.text,
            clientname: _clientCtr.text,
            todo: todo,
            action: action,
            casedocfile: caseDocFile,
            appointment: DateFormatter.formatYYYYMMDD(nextDate!),
            status: _status,
          ),
        );
      }

      returnedData.fold((error) {
        emit(AddEditDiaryError(error));
      }, (data) {
        emit(AddEditDiarySuccess(data));
      });
    } catch (e) {
      emit(AddEditDiaryError("Failed to save diary. Please try again."));
    }
  }

  @override
  Future<void> close() {
    _caseNoCtr.dispose();
    _clientCtr.dispose();
    return super.close();
  }
}
