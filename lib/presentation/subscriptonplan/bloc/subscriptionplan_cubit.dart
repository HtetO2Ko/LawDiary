import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:law_diary/domain/subscriptionplan/usecases/subscriptionplan.dart';
import 'package:law_diary/presentation/subscriptonplan/bloc/subscriptionplan_state.dart';
import 'package:law_diary/service_locator.dart';

class SubScriptionPlanCubit extends Cubit<SubScriptionPlanState> {
  SubScriptionPlanCubit() : super(SubScriptionPlanLoading());

  changeSelectedPlan(int index) {
    // _selectedIndex = index;
    // emit(SubScriptionPlanLoaded(
    //     plansList: data,
    //     selectIndex: state is SubScriptionPlanLoaded
    //         ? (state as SubScriptionPlanLoaded).selectIndex
    //         : 0,
    emit((state as SubScriptionPlanLoaded).copyWith(selectIndex: index));
  }

  Future<void> getPlanList() async {
    var returnedData = await sl<GetPlansListUseCase>().call();
    returnedData.fold((error) {
      emit(FailureLoadPlanList(errorMessage: error));
    }, (data) {
      emit(SubScriptionPlanLoaded(
        plansList: data,
        selectIndex: state is SubScriptionPlanLoaded
            ? (state as SubScriptionPlanLoaded).selectIndex
            : 0,
      ));
    });
  }
}
