import 'package:law_diary/domain/diary/entities/diary.dart';

abstract class DiaryListState {}

class DiaryListLoading extends DiaryListState {}

class DiaryListLoaded extends DiaryListState {
  final List<DiaryEntity> diaryList;
  final int dayLefts;

  DiaryListLoaded({required this.diaryList, this.dayLefts = 0});

  DiaryListLoaded copyWith({
    List<DiaryEntity>? diaryList,
    int? dayLefts,
  }) {
    return DiaryListLoaded(
      diaryList: diaryList ?? this.diaryList,
      dayLefts: dayLefts ?? this.dayLefts,
    );
  }
}


class FailureLoadDiaryList extends DiaryListState {
  final String errorMessage;
  FailureLoadDiaryList({required this.errorMessage});
}
