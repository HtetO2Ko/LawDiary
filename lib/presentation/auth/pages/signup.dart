import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:law_diary/common/helper/message/display_message.dart';
import 'package:law_diary/common/helper/navigation/app_navigation.dart';
import 'package:law_diary/core/configs/assets/app_images.dart';
import 'package:law_diary/core/configs/theme/app_colors.dart';
import 'package:law_diary/presentation/auth/bloc/signup/signup_cubit.dart';
import 'package:law_diary/presentation/auth/pages/signin.dart';
import 'package:law_diary/presentation/subscriptonplan/pages/subscriptionplan_page.dart';
import 'package:reactive_button/reactive_button.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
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
                  _nameTextfield(context),
                  _spacing(),
                  _phoneTextfield(context),
                  _spacing(),
                  _emailTextfield(context),
                  _spacing(),
                  _passwordTextField(context),
                  _spacing(),
                  _signUpButton(context),
                  _signIn(),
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

  Widget _nameTextfield(BuildContext context) {
    return TextField(
      controller: context.read<SignUpCubit>().nameCtr,
      keyboardType: TextInputType.name,
      decoration: InputDecoration(
        label: Text(
          "name".tr(),
          style: TextStyle(
            color: Colors.black54,
          ),
        ),
      ),
    );
  }

  Widget _phoneTextfield(BuildContext context) {
    return TextField(
      controller: context.read<SignUpCubit>().phoneCtr,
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

  Widget _emailTextfield(BuildContext context) {
    return TextField(
      controller: context.read<SignUpCubit>().emailCtr,
      keyboardType: TextInputType.emailAddress,
      decoration: InputDecoration(
        label: Text(
          "email".tr(),
          style: TextStyle(
            color: Colors.black54,
          ),
        ),
      ),
    );
  }

  Widget _passwordTextField(BuildContext context) {
    return TextField(
      controller: context.read<SignUpCubit>().passwordCtr,
      obscureText: context.read<SignUpCubit>().isVisibility!,
      decoration: InputDecoration(
        label: Text(
          "psw".tr(),
          style: TextStyle(
            color: Colors.black54,
          ),
        ),
        suffix: GestureDetector(
          onTap: () => context.read<SignUpCubit>().changeVisibility(),
          child: Icon(
            context.watch<SignUpCubit>().isVisibility!
                ? Icons.visibility
                : Icons.visibility_off,
            color: AppColors.primary,
          ),
        ),
      ),
    );
  }

  Widget _signUpButton(BuildContext context) {
    return ReactiveButton(
      title: 'sign-up'.tr(),
      activeColor: AppColors.btnColor,
      height: 50,
      onPressed: context.watch<SignUpCubit>().signIn,
      onSuccess: () {
        context.read<SignUpCubit>().phoneCtr!.text = '';
        context.read<SignUpCubit>().passwordCtr!.text = '';
        AppNavigator.pushAndRemove(context, SubScriptionPlanPage());
      },
      onFailure: (error) {
        DisplayMessage.showSnackBar(error, false);
      },
    );
  }

  Widget _signIn() {
    return InkWell(
      onTap: () => AppNavigator.push(context, SignInPage()),
      child: Padding(
        padding: const EdgeInsets.only(top: 10, right: 10),
        child: Align(
          alignment: Alignment.centerRight,
          child: Text(
            "sign-in".tr(),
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
