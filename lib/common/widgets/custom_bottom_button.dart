import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:law_diary/common/widgets/loading.dart';
import 'package:law_diary/core/configs/theme/app_colors.dart';

class CustomBottomButton extends StatelessWidget {
  final void Function()? onTap;
  final bool isLoading;
  const CustomBottomButton({
    super.key,
    required this.onTap,
    required this.isLoading,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70,
      color: Colors.transparent,
      padding: EdgeInsets.only(bottom: 20, right: 16, left: 16),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: 40,
          decoration: BoxDecoration(
            color: AppColors.btnColor,
            borderRadius: BorderRadius.circular(10),
          ),
          child: isLoading
              ? LoadingForButton()
              : Center(
                  child: Text(
                    "save".tr(),
                    style: TextStyle(color: AppColors.primary),
                  ),
                ),
        ),
      ),
    );
  }
}
