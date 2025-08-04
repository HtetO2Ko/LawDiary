import 'package:flutter/material.dart';
import 'package:law_diary/core/configs/theme/app_colors.dart';

class CustomFloatingActionButton extends StatelessWidget {
  final void Function()? onTap;
  final IconData? icon;
  const CustomFloatingActionButton({
    super.key,
    required this.onTap,
    this.icon = Icons.add
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      child: Container(
        height: 50,
        width: 50,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(50),
          color: AppColors.tableBody,
        ),
        child: Center(
            child: Icon(
          icon,
          size: 25,
          color: AppColors.primary,
        )),
      ),
    );
  }
}
