import 'package:dartz/dartz.dart';
import 'package:law_diary/common/helper/mapper/diary.dart';
import 'package:law_diary/data/dairies/models/create_diary.dart';
import 'package:law_diary/data/dairies/models/diary_list_filter.dart';
import 'package:law_diary/data/dairies/models/diaryhistory_req_params.dart';
import 'package:law_diary/data/dairies/models/update_diary.dart';
import 'package:law_diary/data/dairies/sources/diary_api_service.dart';
import 'package:law_diary/data/dairies/models/diary.dart';
import 'package:law_diary/domain/diary/repositories/diary.dart';
import 'package:law_diary/service_locator.dart';

class DiaryRepositoryImpl extends DiaryRepository {
  @override
  Future<Either> getDiaryList() async {
    var data = await sl<DiaryApiService>().getDiaryList();
    return data.fold((error) {
      return Left(error);
    }, (data) {
      var diaries = List.from(data['data'])
          .map((item) => DiaryMapper.toEntity(DiaryModel.fromJson(item)))
          .toList();
      return Right(diaries);
    });
  }

  @override
  Future<Either> getDiaryListFilter(DiaryListFilter params) async {
    var data = await sl<DiaryApiService>().getDiaryListFilter(params);
    return data.fold((error) {
      return Left(error);
    }, (data) {
      var diaries = List.from(data['data'])
          .map((item) => DiaryMapper.toEntity(DiaryModel.fromJson(item)))
          .toList();
      return Right(diaries);
    });
  }

  @override
  Future<Either> getDiaryHistory(DiaryHistoryReqParams params) async {
    var data = await sl<DiaryApiService>().getDiaryHistory(params);
    return data.fold((error) {
      return Left(error);
    }, (data) {
      var diaries = List.from(data['data'])
          .map((item) => DiaryMapper.toEntity(DiaryModel.fromJson(item)))
          .toList();
      return Right(diaries);
    });
  }

  @override
  Future<Either> createDiary(CreateDiaryParams params) async {
    var data = await sl<DiaryApiService>().createDiary(params);
    return data.fold((error) {
      return Left(error);
    }, (data) {
      return Right(data);
    });
  }

  @override
  Future<Either> updateDiary(UpdateDiaryParams params) async {
    var data = await sl<DiaryApiService>().updateDiary(params);
    return data.fold((error) {
      return Left(error);
    }, (data) {
      return Right(data);
    });
  }
}
