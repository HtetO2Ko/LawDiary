import 'package:dartz/dartz.dart';
import 'package:law_diary/data/dairies/models/create_diary.dart';
import 'package:law_diary/data/dairies/models/diary_list_filter.dart';
import 'package:law_diary/data/dairies/models/diaryhistory_req_params.dart';
import 'package:law_diary/data/dairies/models/update_diary.dart';

abstract class DiaryRepository {
  Future<Either> getDiaryList();
  Future<Either> getDiaryListFilter(DiaryListFilter params);
  Future<Either> getDiaryHistory(DiaryHistoryReqParams params);
  Future<Either> createDiary(CreateDiaryParams params);
  Future<Either> updateDiary(UpdateDiaryParams params);
}
