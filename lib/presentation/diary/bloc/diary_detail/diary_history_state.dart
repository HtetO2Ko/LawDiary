import 'package:law_diary/domain/diary/entities/diary.dart';

abstract class DiaryHistoryState {}

class DiaryHistoryLoading extends DiaryHistoryState {}

class DiaryHistoryError extends DiaryHistoryState {
  final String errorMessage;
  DiaryHistoryError({required this.errorMessage});
}

class DiaryHistoryLoaded extends DiaryHistoryState {
  final List<DiaryEntity> diaryHistory;
  DiaryHistoryLoaded({required this.diaryHistory});
}
