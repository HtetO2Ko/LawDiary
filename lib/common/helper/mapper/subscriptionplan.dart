import 'package:law_diary/data/subscriptionplan/models/subscriptionplan.dart';
import 'package:law_diary/domain/subscriptionplan/entities/subscriptionplan.dart';

class SubScriptionPlanMapper {
  static SubScriptionPlanEntity toEntity(SubScriptionPlanModel subscriptionplan) {
    return SubScriptionPlanEntity(
      name: subscriptionplan.name,
      price: subscriptionplan.price,
      durationdays: subscriptionplan.durationdays,
      subscriptionplanid: subscriptionplan.subscriptionplanid,
    );
  }
}
