import 'package:dartz/dartz.dart';
import 'package:law_diary/core/usecase/usecase.dart';
import 'package:law_diary/data/dairies/models/diary_list_filter.dart';
import 'package:law_diary/domain/diary/repositories/diary.dart';
import 'package:law_diary/service_locator.dart';

class GetDiaryListUseCase extends UseCase<Either, dynamic> {
  @override
  Future<Either> call({params}) async {
    return await sl<DiaryRepository>().getDiaryList();
  }
}

class GetDiaryListFilterUseCase extends UseCase<Either, DiaryListFilter> {
  @override
  Future<Either> call({DiaryListFilter? params}) async {
    return await sl<DiaryRepository>().getDiaryListFilter(params!);
  }
}
