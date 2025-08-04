import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:law_diary/common/helper/navigation/app_navigation.dart';
import 'package:law_diary/common/widgets/app_bar.dart';
import 'package:law_diary/core/configs/theme/app_colors.dart';
import 'package:law_diary/domain/diary/entities/diary.dart';
import 'package:law_diary/presentation/diary/pages/add_edit_diary.dart';
import 'package:law_diary/presentation/diary/widgets/diary_detail_card.dart';
import 'package:law_diary/presentation/diary/widgets/diary_history_table.dart';

class DiaryDetail extends StatelessWidget {
  final DiaryEntity diary;
  const DiaryDetail({super.key, required this.diary});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BasicAppbar(
        title: Text("diary-detail".tr()),
        action: diary.status == 3
            ? null
            : InkWell(
                onTap: () => AppNavigator.push(
                  context,
                  AddEditDiaryPage(editData: diary),
                ),
                child: SizedBox(
                  width: 50,
                  height: 50,
                  child: Center(
                    child: Icon(
                      Icons.edit,
                      color: AppColors.primary,
                      size: 20,
                    ),
                  ),
                ),
              ),
      ),
      body: Column(
        children: [
          DiaryDetailCard(
            diary: diary,
          ),
          DiaryHistoryTable(
            diary: diary,
          ),
        ],
      ),
    );
  }
}
