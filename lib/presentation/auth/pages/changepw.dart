import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_advanced_drawer/flutter_advanced_drawer.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:law_diary/common/helper/message/display_message.dart';
import 'package:law_diary/common/helper/navigation/app_navigation.dart';
import 'package:law_diary/common/widgets/app_bar.dart';
import 'package:law_diary/common/widgets/custom_bottom_button.dart';
import 'package:law_diary/common/widgets/custom_drawer.dart';
import 'package:law_diary/core/configs/theme/app_colors.dart';
import 'package:law_diary/globals.dart';
import 'package:law_diary/presentation/auth/bloc/changepw/changepw_cubit.dart';
import 'package:law_diary/presentation/auth/bloc/changepw/changepw_state.dart';
import 'package:law_diary/presentation/diary/pages/diary.dart';

class ChangePasswordPage extends StatelessWidget {
  const ChangePasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomDrawer(
      child: BlocProvider(
        create: (_) => ChangePWCubit(),
        child: BlocConsumer<ChangePWCubit, ChangePWState>(
          listener: (context, state) {
            if (state is ChangePwSuccess) {
              DisplayMessage.showSnackBar(
                "changepw-success",
                true,
              );
              advancedDrawerController.hideDrawer();
              AppNavigator.pushReplacement(context, DiaryPage());
            } else if (state is ChangePwError) {
              DisplayMessage.showSnackBar(
                state.errorMessage,
                false,
              );
            }
          },
          builder: (context, state) {
            final cubit = context.read<ChangePWCubit>();
            final cubitWatch = context.watch<ChangePWCubit>();
            return GestureDetector(
              onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
              child: Scaffold(
                appBar: BasicAppbar(
                  title: Text("change-psw".tr()),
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
                ),
                body: Padding(
                  padding: EdgeInsets.fromLTRB(20, 0, 20, 0),
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        _passwordTextField(
                          hintText: "old-psw",
                          ctr: cubit.oldPswCtr,
                          isVisibility: cubit.isOldVisibility!,
                          watchIsVisibility: cubitWatch.isOldVisibility!,
                          onTap: () => cubit.changeOldVisibility(),
                        ),
                        _spacing(),
                        _passwordTextField(
                          hintText: 'new-psw',
                          ctr: cubit.newPswCtr,
                          isVisibility: cubit.isNewVisibility!,
                          watchIsVisibility: cubitWatch.isNewVisibility!,
                          onTap: () => cubit.changeNewVisibility(),
                        ),
                        _spacing(),
                        _passwordTextField(
                          hintText: 'confirm-psw',
                          ctr: cubit.confirmPswCtr,
                          isVisibility: cubit.isConfirmVisibility!,
                          watchIsVisibility: cubitWatch.isConfirmVisibility!,
                          onTap: () => cubit.changeConfirmVisibility(),
                        ),
                      ],
                    ),
                  ),
                ),
                bottomNavigationBar: CustomBottomButton(
                  onTap: () => cubit.changePw(),
                  isLoading: cubit.isLoading,
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _spacing() {
    return SizedBox(
      height: 15,
    );
  }

  Widget _passwordTextField({
    required hintText,
    required TextEditingController ctr,
    required bool isVisibility,
    required bool watchIsVisibility,
    required void Function() onTap,
  }) {
    return TextField(
      controller: ctr,
      obscureText: isVisibility,
      decoration: InputDecoration(
        label: Text(
          "$hintText".tr(),
          style: TextStyle(
            color: Colors.black54,
          ),
        ),
        suffix: GestureDetector(
          onTap: onTap,
          child: Icon(
            watchIsVisibility ? Icons.visibility : Icons.visibility_off,
            color: AppColors.primary,
          ),
        ),
      ),
    );
  }
}
