import 'package:dartz/dartz.dart';
import 'package:law_diary/core/usecase/usecase.dart';
import 'package:law_diary/data/dairies/models/diaryhistory_req_params.dart';
import 'package:law_diary/domain/diary/repositories/diary.dart';
import 'package:law_diary/service_locator.dart';

class GetDiaryHistoryUseCase extends UseCase<Either, DiaryHistoryReqParams> {
  @override
  Future<Either> call({DiaryHistoryReqParams? params}) async {
    return await sl<DiaryRepository>().getDiaryHistory(params!);
  }
}
