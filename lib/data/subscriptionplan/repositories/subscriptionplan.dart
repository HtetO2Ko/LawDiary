import 'package:dartz/dartz.dart';
import 'package:law_diary/common/helper/mapper/subscriptionplan.dart';
import 'package:law_diary/data/subscriptionplan/models/subscriptionplan.dart';
import 'package:law_diary/data/subscriptionplan/source/subscriptionplan_api_service.dart';
import 'package:law_diary/domain/subscriptionplan/repositories/subscriptionplan.dart';
import 'package:law_diary/service_locator.dart';

class SubScriptionPlanRepositoryImpl extends SubScriptionPlanRepository {
  @override
  Future<Either> getSubScriptionPlan() async {
    var data = await sl<SubScriptionPlanApiService>().getSubScriptionPlan();
    return data.fold((error) {
      return Left(error);
    }, (data) {
      var diaries = List.from(data['data'])
          .map((item) => SubScriptionPlanMapper.toEntity(SubScriptionPlanModel.fromJson(item)))
          .toList();
      return Right(diaries);
    });
  }
}
