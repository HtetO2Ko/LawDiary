import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:law_diary/common/helper/navigation/app_navigation.dart';
import 'package:law_diary/data/dairies/models/diaryhistory_req_params.dart';
import 'package:law_diary/domain/diary/entities/diary.dart';
import 'package:law_diary/domain/diary/usecases/get_diary_history.dart';
import 'package:law_diary/presentation/diary/bloc/diary_detail/diary_history_state.dart';
import 'package:law_diary/presentation/note/pages/note.dart';
import 'package:law_diary/service_locator.dart';

class DiaryHistoryCubit extends Cubit<DiaryHistoryState> {
  DiaryHistoryCubit() : super(DiaryHistoryLoading());

  Future<void> getDiaryHistory(DiaryEntity diary) async {
    var returnedData = await sl<GetDiaryHistoryUseCase>().call(
      params: DiaryHistoryReqParams(diaryid: diary.diaryid ?? ''),
    );
    returnedData.fold((error) {
      emit(DiaryHistoryError(errorMessage: error));
    }, (data) {
      emit(DiaryHistoryLoaded(diaryHistory: data));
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
    if (currentState is DiaryHistoryLoaded) {
      emit(DiaryHistoryLoaded(diaryHistory: currentState.diaryHistory));
    }
  }
}
