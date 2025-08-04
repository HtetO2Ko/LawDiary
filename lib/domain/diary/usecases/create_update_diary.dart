import 'package:dartz/dartz.dart';
import 'package:law_diary/core/usecase/usecase.dart';
import 'package:law_diary/data/dairies/models/create_diary.dart';
import 'package:law_diary/data/dairies/models/update_diary.dart';
import 'package:law_diary/domain/diary/repositories/diary.dart';
import 'package:law_diary/service_locator.dart';

class CreateDiaryUseCase extends UseCase<Either, CreateDiaryParams> {
  @override
  Future<Either> call({CreateDiaryParams? params}) async {
    return await sl<DiaryRepository>().createDiary(params!);
  }
}

class UpdateDiaryUseCase extends UseCase<Either, UpdateDiaryParams> {
  @override
  Future<Either> call({UpdateDiaryParams? params}) async {
    return await sl<DiaryRepository>().updateDiary(params!);
  }
}
