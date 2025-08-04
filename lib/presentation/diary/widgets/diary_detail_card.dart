import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:law_diary/common/constants/app_constants.dart';
import 'package:law_diary/common/utils/date_formatter.dart';
import 'package:law_diary/core/configs/theme/app_colors.dart';
import 'package:law_diary/core/configs/theme/app_text_styles.dart';
import 'package:law_diary/domain/diary/entities/diary.dart';
import 'package:law_diary/presentation/diary/bloc/diary_detail/diary_detail_cubit.dart';
import 'package:law_diary/presentation/diary/bloc/diary_detail/diary_detail_state.dart';

class DiaryDetailCard extends StatelessWidget {
  final DiaryEntity diary;
  const DiaryDetailCard({super.key, required this.diary});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => DiaryDetailCubit(),
      child: BlocBuilder<DiaryDetailCubit, DiaryDetailState>(
        builder: (context, state) {
          return Container(
            margin: const EdgeInsets.symmetric(
              horizontal: AppConstants.defaultMargin,
              vertical: 19,
            ),
            padding: const EdgeInsets.all(AppConstants.defaultPadding),
            decoration: BoxDecoration(
              color: AppColors.tableBody,
              borderRadius:
                  BorderRadius.circular(AppConstants.defaultBorderRadius),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildSection(
                  title: "case-no",
                  content: diary.causenum ?? "",
                ),
                _buildRowSection(
                  leftTitle: "client",
                  rightTitle: "case-type",
                  leftContent: diary.clientname ?? "",
                  rightContent: diary.casetype ?? "",
                ),
                _buildRowSection(
                  leftTitle: "pre-date",
                  rightTitle: "appointment-date",
                  leftContent: diary.previousdate == null
                      ? ""
                      : DateFormatter.formatDDMMYYYY(diary.previousdate!),
                  rightContent: diary.appointment == null
                      ? ""
                      : DateFormatter.formatDDMMYYYY(diary.appointment!),
                ),
                _buildRowSection(
                  leftTitle: "pre-action",
                  rightTitle: "to-do",
                  leftContent: "${diary.action['title']}",
                  rightContent: "${diary.todo['title']}",
                  isFolder: true,
                  leftOnTap: () => context
                      .read<DiaryDetailCubit>()
                      .gotoNote(context, editNote: diary.action),
                  rightOnTap: () => context
                      .read<DiaryDetailCubit>()
                      .gotoNote(context, editNote: diary.todo),
                ),
                _buildSection(
                    title: "case-doc-file",
                    content: "${diary.casedocfile['title']}",
                    isFolder: true,
                    onTap: () => context
                        .read<DiaryDetailCubit>()
                        .gotoNote(context, editNote: diary.casedocfile)),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildSection(
      {required String title,
      required String content,
      bool isFolder = false,
      void Function()? onTap}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTitle(title),
          isFolder
              ? _buildFolder(content, onTap: onTap)
              : _buildContent(content),
        ],
      ),
    );
  }

  Widget _buildRowSection({
    required String leftTitle,
    required String rightTitle,
    required String leftContent,
    required String rightContent,
    void Function()? leftOnTap,
    void Function()? rightOnTap,
    bool isFolder = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: _buildTitle(leftTitle)),
              const SizedBox(width: 20),
              Expanded(child: _buildTitle(rightTitle)),
            ],
          ),
          const SizedBox(height: 4),
          isFolder
              ? _buildFolderRow(leftContent, rightContent,
                  leftOnTap: leftOnTap, rightOnTap: rightOnTap)
              : _buildTextRow(leftContent, rightContent),
        ],
      ),
    );
  }

  Widget _buildTitle(String title) {
    return Text(
      title.tr(),
      style: AppTextStyles.titleTextStyle,
    );
  }

  Widget _buildContent(String content) {
    return Text(
      content,
      maxLines: 5,
      overflow: TextOverflow.ellipsis,
      style: AppTextStyles.bodyTextStyle,
    );
  }

  Widget _buildTextRow(String leftContent, String rightContent) {
    return Row(
      children: [
        Expanded(child: _buildContent(leftContent)),
        const SizedBox(width: 20),
        Expanded(child: _buildContent(rightContent)),
      ],
    );
  }

  Widget _buildFolderRow(
    String leftContent,
    String rightContent, {
    void Function()? leftOnTap,
    void Function()? rightOnTap,
  }) {
    return Row(
      children: [
        Expanded(
          child: _buildFolder(
            leftContent,
            onTap: leftOnTap,
          ),
        ),
        const SizedBox(width: 20),
        Expanded(
          child: _buildFolder(
            rightContent,
            onTap: rightOnTap,
          ),
        ),
      ],
    );
  }

  Widget _buildFolder(String content, {void Function()? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: AppColors.folderBackground,
          borderRadius: BorderRadius.circular(5),
        ),
        child: Row(
          children: [
            const Icon(Icons.folder, size: 18, color: AppColors.primary),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                content,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.bodyTextStyle,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
