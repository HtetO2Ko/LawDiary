import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:law_diary/common/helper/message/display_message.dart';
import 'package:law_diary/common/helper/navigation/app_navigation.dart';
import 'package:law_diary/core/configs/assets/app_images.dart';
import 'package:law_diary/core/configs/theme/app_colors.dart';
import 'package:law_diary/presentation/auth/bloc/signin/signin_cubit.dart';
import 'package:law_diary/presentation/auth/pages/signup.dart';
import 'package:law_diary/presentation/diary/pages/diary.dart';
import 'package:reactive_button/reactive_button.dart';

class SignInPage extends StatefulWidget {
  const SignInPage({super.key});

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: Scaffold(
        body: SafeArea(
          minimum: EdgeInsets.fromLTRB(20, 0, 20, 0),
          child: Center(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  _logoImage(),
                  _spacing(),
                  _phoneTextField(context),
                  _spacing(),
                  _passwordTextField(context),
                  _spacing(),
                  _signInButton(context),
                  _signUp(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _spacing() {
    return SizedBox(
      height: 15,
    );
  }

  Widget _logoImage() {
    return Center(
      child: Image.asset(
        AppImages.splashImg,
        width: 100,
        height: 100,
      ),
    );
  }

  Widget _phoneTextField(BuildContext context) {
    return TextField(
      controller: context.read<SignInCubit>().phoneCtr,
      keyboardType: TextInputType.phone,
      decoration: InputDecoration(
        label: Text(
          "phone".tr(),
          style: TextStyle(
            color: Colors.black54,
          ),
        ),
      ),
    );
  }

  Widget _passwordTextField(BuildContext context) {
    return TextField(
      controller: context.read<SignInCubit>().passwordCtr,
      obscureText: context.read<SignInCubit>().isVisibility!,
      decoration: InputDecoration(
        label: Text(
          "psw".tr(),
          style: TextStyle(
            color: Colors.black54,
          ),
        ),
        suffix: GestureDetector(
          onTap: () => context.read<SignInCubit>().changeVisibility(),
          child: Icon(
            context.watch<SignInCubit>().isVisibility!
                ? Icons.visibility
                : Icons.visibility_off,
            color: AppColors.primary,
          ),
        ),
      ),
    );
  }

  Widget _signInButton(BuildContext context) {
    return ReactiveButton(
      title: 'sign-in'.tr(),
      activeColor: AppColors.btnColor,
      height: 50,
      onPressed: context.watch<SignInCubit>().signIn,
      onSuccess: () {
        context.read<SignInCubit>().phoneCtr!.text = '';
        context.read<SignInCubit>().passwordCtr!.text = '';
        AppNavigator.pushAndRemove(context, DiaryPage());
      },
      onFailure: (error) {
        DisplayMessage.showSnackBar(error, false);
      },
    );
  }

  Widget _signUp() {
    return InkWell(
      onTap: () => AppNavigator.push(context, SignUpPage()),
      child: Padding(
        padding: const EdgeInsets.only(top: 10, right: 10),
        child: Align(
          alignment: Alignment.centerRight,
          child: Text(
            "sign-up".tr(),
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              decoration: TextDecoration.underline,
              color: AppColors.primary,
            ),
          ),
        ),
      ),
    );
  }
}
