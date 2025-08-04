import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:law_diary/common/constants/table_header_type.dart';
import 'package:law_diary/common/widgets/display_error.dart';
import 'package:law_diary/common/widgets/loading.dart';
import 'package:law_diary/common/widgets/table/diary_table_headers.dart';
import 'package:law_diary/common/widgets/table/diary_table_body.dart';
import 'package:law_diary/domain/diary/entities/diary.dart';
import 'package:law_diary/presentation/diary/bloc/diary_detail/diary_history_cubit.dart';
import 'package:law_diary/presentation/diary/bloc/diary_detail/diary_history_state.dart';

class DiaryHistoryTable extends StatelessWidget {
  final DiaryEntity diary;
  const DiaryHistoryTable({super.key, required this.diary});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => DiaryHistoryCubit()..getDiaryHistory(diary),
      child: BlocBuilder<DiaryHistoryCubit, DiaryHistoryState>(
        builder: (context, state) {
          if (state is DiaryHistoryLoading) {
            return Loading();
          }

          if (state is DiaryHistoryError) {
            return DisplayError(errorMessage: state.errorMessage);
          }

          if (state is DiaryHistoryLoaded) {
            return state.diaryHistory.isEmpty
                ? Container()
                : Expanded(
                    child: Align(
                      alignment: Alignment.topCenter,
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(15, 10, 15, 0),
                          child: Column(
                            children: [
                              const DiaryTableHeaders(
                                type: TableHeaderType.history,
                              ),
                              Expanded(
                                child: SingleChildScrollView(
                                  scrollDirection: Axis.vertical,
                                  child: Padding(
                                    padding: const EdgeInsets.only(bottom: 20),
                                    child: DiaryTableBody(
                                      diaryList: state.diaryHistory,
                                      type: TableHeaderType.history,
                                    ),
                                  ),
                                ),
                              )
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
          }

          return Container();
        },
      ),
    );
  }
}
