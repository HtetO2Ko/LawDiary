import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:law_diary/core/configs/theme/app_colors.dart';
import 'package:law_diary/presentation/subscriptonplan/bloc/subscriptionplan_cubit.dart';
import 'package:law_diary/presentation/subscriptonplan/bloc/subscriptionplan_state.dart';
import 'package:law_diary/presentation/subscriptonplan/widgets/plan_card.dart';

class SubScriptionPlanPage extends StatelessWidget {
  const SubScriptionPlanPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SubScriptionPlanCubit, SubScriptionPlanState>(
      builder: (context, state) {
        final subscriptionCubit = context.read<SubScriptionPlanCubit>();
        if (state is SubScriptionPlanLoaded) {
          return Scaffold(
            backgroundColor: AppColors.background,
            body: Center(
              child: Container(
                margin: const EdgeInsets.all(24),
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 10,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'Special Plans',
                      style:
                          TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Pick the right plan for you',
                      style: TextStyle(fontSize: 16, color: Colors.black54),
                    ),
                    const SizedBox(height: 24),
                    ...List.generate(state.plansList.length, (index) {
                      final plan = state.plansList[index];
                      return Column(
                        children: [
                          PlanCard(
                            plan: plan,
                            isSelected: state.selectIndex == index,
                            onTap: () => subscriptionCubit.changeSelectedPlan(index),
                          ),
                          const SizedBox(height: 16),
                        ],
                      );
                    }),
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: GestureDetector(
                        onTap: () {},
                        child: Container(
                          decoration: BoxDecoration(
                            color: const Color(0xFF967E76),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Center(
                            child: Text(
                              "Subscribe",
                              style:
                                  TextStyle(color: Colors.white, fontSize: 16),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }
        return Container();
      },
    );
  }
}
