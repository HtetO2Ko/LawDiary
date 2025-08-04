import 'package:dartz/dartz.dart';
import 'package:law_diary/core/usecase/usecase.dart';
import 'package:law_diary/domain/subscriptionplan/repositories/subscriptionplan.dart';
import 'package:law_diary/service_locator.dart';

class GetPlansListUseCase extends UseCase<Either, dynamic> {
  @override
  Future<Either> call({params}) async {
    return await sl<SubScriptionPlanRepository>().getSubScriptionPlan();
  }
}
