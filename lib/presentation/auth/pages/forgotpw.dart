import 'package:flutter/material.dart';
import 'package:law_diary/common/widgets/app_bar.dart';
import 'package:law_diary/common/widgets/custom_drawer.dart';

class ForgotPWPage extends StatelessWidget {
  const ForgotPWPage({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomDrawer(
      child: Scaffold(
        appBar: BasicAppbar(),
      ),
    );
  }
}
