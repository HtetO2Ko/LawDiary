import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:law_diary/common/constants/api_url.dart';
import 'package:law_diary/core/network/dio_client.dart';
import 'package:law_diary/service_locator.dart';

abstract class SubScriptionPlanApiService {
  Future<Either> getSubScriptionPlan();
}

class SubScriptionPlanApiServiceImpl extends SubScriptionPlanApiService {
  @override
  Future<Either> getSubScriptionPlan() async {
    try {
      var response = await sl<DioClient>().post(
        ApiUrl.getAllPlans,
      );

      return Right(response.data);
    } on DioException catch (e) {
      return Left(e.response!.data['message']);
    }
  }
}
