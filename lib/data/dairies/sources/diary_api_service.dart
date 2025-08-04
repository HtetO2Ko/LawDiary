import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:law_diary/common/constants/api_url.dart';
import 'package:law_diary/core/network/dio_client.dart';
import 'package:law_diary/data/dairies/models/create_diary.dart';
import 'package:law_diary/data/dairies/models/diary_list_filter.dart';
import 'package:law_diary/data/dairies/models/diaryhistory_req_params.dart';
import 'package:law_diary/data/dairies/models/update_diary.dart';
import 'package:law_diary/domain/auth/usecases/userdata.dart';
import 'package:law_diary/service_locator.dart';

abstract class DiaryApiService {
  Future<Either> getDiaryList();
  Future<Either> getDiaryListFilter(DiaryListFilter params);
  Future<Either> getDiaryHistory(DiaryHistoryReqParams params);
  Future<Either> createDiary(CreateDiaryParams params);
  Future<Either> updateDiary(UpdateDiaryParams params);
}

class DiaryApiServiceImpl extends DiaryApiService {
  @override
  Future<Either> getDiaryList() async {
    final Map<String, dynamic> userData = await sl<UserDataUseCase>().call();

    try {
      var response = await sl<DioClient>().get(
        ApiUrl.getAllDiaries + userData['userid'],
      );

      return Right(response.data);
    } on DioException catch (e) {
      return Left(e.response!.data['message']);
    }
  }

  @override
  Future<Either> getDiaryListFilter(DiaryListFilter params) async {
    try {
      var response = await sl<DioClient>().post(
        ApiUrl.getAllDiaries,
        data: params.toMap(),
      );

      return Right(response.data);
    } on DioException catch (e) {
      return Left(e.response!.data['message']);
    }
  }

  @override
  Future<Either> getDiaryHistory(DiaryHistoryReqParams params) async {
    try {
      var response = await sl<DioClient>().get(
        ApiUrl.getDiaryHistory + params.diaryid,
      );

      return Right(response.data);
    } on DioException catch (e) {
      return Left(e.response!.data['message']);
    }
  }

  @override
  Future<Either> createDiary(CreateDiaryParams params) async {
    try {
      var response = await sl<DioClient>().post(
        ApiUrl.createDiary,
        data: params.toMap(),
      );

      return Right(response.data);
    } on DioException catch (e) {
      return Left(e.response!.data['message']);
    }
  }

  @override
  Future<Either> updateDiary(UpdateDiaryParams params) async {
    try {
      var response = await sl<DioClient>().put(
        ApiUrl.updateDiary + params.diaryid,
        data: params.toMap(),
      );

      return Right(response.data);
    } on DioException catch (e) {
      return Left(e.response!.data['message']);
    }
  }
}
