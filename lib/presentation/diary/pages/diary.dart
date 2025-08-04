import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:law_diary/common/utils/date_formatter.dart';
import 'package:law_diary/common/widgets/app_bar.dart';
import 'package:law_diary/common/widgets/custom_drawer.dart';
import 'package:law_diary/common/widgets/display_error.dart';
import 'package:law_diary/common/widgets/loading.dart';
import 'package:law_diary/core/configs/theme/app_colors.dart';
import 'package:law_diary/globals.dart';
import 'package:flutter_advanced_drawer/flutter_advanced_drawer.dart';
import 'package:law_diary/presentation/diary/bloc/diary/diary_list_cubit.dart';
import 'package:law_diary/presentation/diary/bloc/diary/diary_list_state.dart';
import 'package:law_diary/presentation/diary/widgets/diary_table.dart';
import 'package:law_diary/presentation/drawer/bloc/drawer_state.dart';
import 'package:law_diary/presentation/drawer/bloc/drawer_cubit.dart';

class DiaryPage extends StatelessWidget {
  const DiaryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => DiaryListCubit()..checkDeviceID(context),
      child: BlocBuilder<DrawerCubit, DrawerState>(
        builder: (context, drawerState) {
          return CustomDrawer(
            child: BlocBuilder<DiaryListCubit, DiaryListState>(
              builder: (context, state) {
                return Scaffold(
                  appBar: BasicAppbar(
                    title: Text("diary".tr()),
                    hideBack: true,
                    leading: InkWell(
                      onTap: handleMenuButtonPressed,
                      child: ValueListenableBuilder<AdvancedDrawerValue>(
                        valueListenable: advancedDrawerController,
                        builder: (_, value, __) {
                          return AnimatedSwitcher(
                            duration: Duration(milliseconds: 250),
                            child: Icon(
                              value.visible ? Icons.clear : Icons.menu,
                              key: ValueKey<bool>(value.visible),
                            ),
                          );
                        },
                      ),
                    ),
                    height: 110,
                    bottom: PreferredSize(
                      preferredSize: Size.fromHeight(0),
                      child: InkWell(
                        onTap: () {
                          context.read<DiaryListCubit>().changeDate(context);
                        },
                        child: BlocBuilder<DiaryListCubit, DiaryListState>(
                          builder: (context, state) {
                            final selectedDate =
                                context.read<DiaryListCubit>().selectedDate;
                            return Container(
                              height: 40,
                              width: screenWidth(context),
                              margin: const EdgeInsets.fromLTRB(15, 10, 10, 10),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                  color: AppColors.primary,
                                ),
                              ),
                              padding: EdgeInsets.only(left: 15, right: 15),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Align(
                                    alignment: Alignment.centerLeft,
                                    child: Text(
                                      selectedDate != null
                                          ? DateFormatter.formatDDMMYYYY(
                                              selectedDate)
                                          : "Select Date",
                                      textAlign: TextAlign.left,
                                      style: TextStyle(
                                        fontSize: 15,
                                        color: AppColors.primary,
                                      ),
                                    ),
                                  ),
                                  Icon(
                                    Icons.arrow_drop_down_outlined,
                                    size: 23,
                                    color: AppColors.primary,
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                    action: Container(
                      height: 50,
                      margin: EdgeInsets.only(right: 10),
                      child: Center(
                        child: Text(
                          context.read<DiaryListCubit>().dayLefts == 1 ? "${context.read<DiaryListCubit>().dayLefts} day left" : "${context.read<DiaryListCubit>().dayLefts} days left",
                          style: TextStyle(
                            color: AppColors.primary,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ),
                  ),
                  body: BlocBuilder<DiaryListCubit, DiaryListState>(
                    builder: (context, state) {
                      if (state is DiaryListLoading) {
                        return Loading();
                      }

                      if (state is DiaryListLoaded) {
                        return DiaryTable(diaryList: state.diaryList);
                      }

                      if (state is FailureLoadDiaryList) {
                        return DisplayError(errorMessage: state.errorMessage);
                      }

                      return Container();
                    },
                  ),
                  floatingActionButton: GestureDetector(
                    onTap: () =>
                        context.read<DiaryListCubit>().gotoDiary(context),
                    child: Container(
                      height: 50,
                      width: 50,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(50),
                        color: AppColors.tableBody,
                      ),
                      child: Center(
                        child: Icon(
                          Icons.add,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
