import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:law_diary/common/constants/diary_date_type.dart';
import 'package:law_diary/common/helper/message/display_message.dart';
import 'package:law_diary/common/helper/navigation/app_navigation.dart';
import 'package:law_diary/common/utils/date_formatter.dart';
import 'package:law_diary/common/widgets/app_bar.dart';
import 'package:law_diary/common/widgets/custom_bottom_button.dart';
import 'package:law_diary/core/configs/theme/app_colors.dart';
import 'package:law_diary/core/configs/theme/app_text_styles.dart';
import 'package:law_diary/domain/diary/entities/diary.dart';
import 'package:law_diary/globals.dart';
import 'package:law_diary/presentation/diary/bloc/add_edit_diary/add_edit_diary_cubit.dart';
import 'package:law_diary/presentation/diary/bloc/add_edit_diary/add_edit_diary_state.dart';
import 'package:law_diary/presentation/diary/pages/diary.dart';

class AddEditDiaryPage extends StatelessWidget {
  final DiaryEntity? editData;

  const AddEditDiaryPage({super.key, this.editData});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: BlocProvider(
        create: (context) => AddEditDiaryCubit()..init(editData),
        child: BlocConsumer<AddEditDiaryCubit, AddEditDiaryState>(
          listener: (context, state) {
            if (state is AddEditDiarySuccess) {
              DisplayMessage.showSnackBar(
                "diary-success",
                true,
              );
              if (editData == null) {
                AppNavigator.pop(context, value: true);
              } else {
                AppNavigator.pushReplacement(context, DiaryPage());
              }
            } else if (state is AddEditDiaryError) {
              DisplayMessage.showSnackBar(
                state.message,
                false,
              );
            }
          },
          builder: (context, state) {
            final cubit = context.read<AddEditDiaryCubit>();
            final bool isEditing = cubit.isEditing;
            final String appBarTitle = isEditing ? "edit-diary" : "add-diary";

            return Scaffold(
              appBar: BasicAppbar(
                title: Text(appBarTitle.tr()),
                hideBack: false,
                leading: IconButton(
                  icon: Icon(Icons.arrow_back_ios, color: AppColors.primary),
                  onPressed: () => AppNavigator.pop(context),
                ),
              ),
              body: SingleChildScrollView(
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _labelText("pre-date"),
                      _buildDatePicker(
                        context,
                        cubit: cubit,
                        type: DiaryDateType.previous,
                      ),
                      _spacing(),
                      _labelText("case-no"),
                      _buildTextField(
                        controller: cubit.caseNoCtr,
                      ),
                      _spacing(),
                      _buildRow(
                        leftWidget: _labelText("case-type"),
                        rightWidget: _labelText("client"),
                      ),
                      _buildRow(
                        leftWidget: _buildTextField(
                          controller: cubit.caseTypeCtr,
                        ),
                        rightWidget: _buildTextField(
                          controller: cubit.clientCtr,
                        ),
                      ),
                      _showPreAction(cubit),
                      _spacing(),
                      _buildRow(
                        leftWidget: _labelText("to-do"),
                        rightWidget: _labelText("action"),
                      ),
                      _buildRow(
                        leftWidget: _buildFolder(
                          title: cubit.todo.isEmpty
                              ? "Title..."
                              : cubit.todo['title'],
                          onTap: () => cubit.gotoNote(context, type: 1),
                        ),
                        rightWidget: _buildFolder(
                          title: cubit.action.isEmpty
                              ? "Title..."
                              : cubit.action['title'],
                          onTap: () => cubit.gotoNote(context, type: 2),
                        ),
                      ),
                      _spacing(),
                      _labelText("case-doc-file"),
                      _buildFolder(
                        title: cubit.caseDocFile.isEmpty
                            ? "Title..."
                            : cubit.caseDocFile['title'],
                        onTap: () => cubit.gotoNote(context, type: 3),
                      ),
                      _spacing(),
                      _labelText("appointment-date"),
                      _buildDatePicker(
                        context,
                        cubit: cubit,
                        type: DiaryDateType.next,
                      ),
                      _spacing(),
                      editData == null ? Container() : _buildStatus(cubit),
                      SizedBox(height: 50),
                    ],
                  ),
                ),
              ),
              bottomNavigationBar: CustomBottomButton(
                onTap: () => cubit.saveDiary(),
                isLoading: cubit.isLoading,
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _labelText(String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 5),
      child: Text(
        label.tr(),
        style: TextStyle(
          color: AppColors.primary,
          fontWeight: FontWeight.w400,
          fontSize: 13,
        ),
      ),
    );
  }

  Widget _buildDatePicker(
    BuildContext context, {
    required AddEditDiaryCubit cubit,
    required DiaryDateType type,
  }) {
    return InkWell(
      onTap: () => cubit.changeDate(context, type),
      child: Container(
        height: 60,
        width: screenWidth(context),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppColors.primary),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              type == DiaryDateType.previous
                  ? (cubit.previousDate != null
                      ? DateFormatter.formatDDMMYYYY(cubit.previousDate!)
                      : "Previous Date")
                  : type == DiaryDateType.next
                      ? (cubit.nextDate != null
                          ? DateFormatter.formatDDMMYYYY(cubit.nextDate!)
                          : "Next Date")
                      : "Date",
              textAlign: TextAlign.left,
              style: const TextStyle(
                fontSize: 15,
                color: AppColors.primary,
              ),
            ),
            const Icon(
              Icons.arrow_drop_down_outlined,
              size: 23,
              color: AppColors.primary,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    int maxLines = 1,
  }) {
    return TextField(
      controller: controller,
      maxLines: maxLines,
      enabled: editData == null ? true : false,
      decoration: InputDecoration(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }

  Widget _buildFolder({
    required String title,
    required void Function() onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 60,
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: AppColors.folderBackground,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            const Icon(Icons.folder, size: 18, color: AppColors.primary),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                title == "" ? "TItle..." : title,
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

  Widget _buildRow({required Widget leftWidget, required Widget rightWidget}) {
    return Row(
      children: [
        Expanded(child: leftWidget),
        SizedBox(width: 10),
        Expanded(child: rightWidget),
      ],
    );
  }

  Widget _showPreAction(AddEditDiaryCubit cubit) {
    if (editData == null) {
      return Container();
    } else {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _spacing(),
          _labelText("pre-action"),
          _buildFolder(
            title:
                cubit.preaction.isEmpty ? "Title..." : cubit.preaction['title'],
            onTap: () {},
          ),
        ],
      );
    }
  }

  Widget _buildStatus(AddEditDiaryCubit cubit) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _labelText("Status"),
        Row(
          children: [
            _buildRadio(cubit, "Active", 1),
            _buildRadio(cubit, "Hold", 2),
            _buildRadio(cubit, "Close", 3),
          ],
        ),
      ],
    );
  }

  Widget _buildRadio(AddEditDiaryCubit cubit, String label, int value) {
    return GestureDetector(
      onTap: () => cubit.changeRadio(value),
      child: Row(
        children: [
          Container(
            width: 18,
            height: 18,
            decoration: BoxDecoration(
              color: cubit.status == value ? Colors.blue : null,
              borderRadius: BorderRadius.circular(50),
              border: Border.all(color: Colors.black),
            ),
          ),
          SizedBox(
            width: 5,
          ),
          Text(
            label,
            style: TextStyle(
              color: AppColors.primary,
              fontWeight: FontWeight.w400,
              fontSize: 13,
            ),
          ),
          SizedBox(
            width: 10,
          ),
        ],
      ),
    );
  }

  Widget _spacing() => SizedBox(height: 10);
}
