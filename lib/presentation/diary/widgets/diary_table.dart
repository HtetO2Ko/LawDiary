import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:law_diary/common/constants/table_header_type.dart';
import 'package:law_diary/common/widgets/table/diary_table_headers.dart';
import 'package:law_diary/core/configs/theme/app_colors.dart';
import 'package:law_diary/domain/diary/entities/diary.dart';
import 'package:law_diary/common/widgets/table/diary_table_body.dart';

class DiaryTable extends StatelessWidget {
  final List<DiaryEntity> diaryList;
  const DiaryTable({super.key, required this.diaryList});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(15, 10, 15, 0),
          child: Column(
            children: [
              DiaryTableHeaders(
                type: TableHeaderType.diary,
              ),
              if (diaryList.isEmpty)
                Container(
                  color: AppColors.tableBody,
                  height: 400,
                  width: 1450,
                  child: Center(
                    child: Text(
                      "empty".tr(),
                      style: TextStyle(
                        color: AppColors.primary,
                        fontSize: 23,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              if (diaryList.isNotEmpty)
                DiaryTableBody(
                  diaryList: diaryList,
                  type: TableHeaderType.diary,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
