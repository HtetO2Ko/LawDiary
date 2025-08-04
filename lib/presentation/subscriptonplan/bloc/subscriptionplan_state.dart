import 'package:law_diary/domain/subscriptionplan/entities/subscriptionplan.dart';

abstract class SubScriptionPlanState {}

class SubScriptionPlanLoading extends SubScriptionPlanState {}

class SubScriptionPlanLoaded extends SubScriptionPlanState {
  List<SubScriptionPlanEntity> plansList;
  final int selectIndex;
  SubScriptionPlanLoaded({required this.plansList, required this.selectIndex});
  SubScriptionPlanLoaded copyWith({
    List<SubScriptionPlanEntity>? plansList,
    int? selectIndex,
  }) {
    return SubScriptionPlanLoaded(
      plansList: plansList ?? this.plansList,
      selectIndex: selectIndex ?? this.selectIndex,
    );
  }
}

class FailureLoadPlanList extends SubScriptionPlanState {
  final String errorMessage;
  FailureLoadPlanList({required this.errorMessage});
}
