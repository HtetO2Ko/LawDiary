import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:law_diary/common/helper/navigation/app_navigation.dart';
import 'package:law_diary/presentation/diary/bloc/diary_detail/diary_detail_state.dart';
import 'package:law_diary/presentation/note/pages/note.dart';

class DiaryDetailCubit extends Cubit<DiaryDetailState> {
  DiaryDetailCubit() : super(DiaryDetailInitital());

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
    emit(DiaryDetailLoaded());
  }
}
