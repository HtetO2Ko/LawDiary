import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:law_diary/common/helper/navigation/app_navigation.dart';
import 'package:law_diary/core/configs/assets/app_images.dart';
import 'package:law_diary/presentation/auth/pages/signin.dart';
import 'package:law_diary/presentation/diary/pages/diary.dart';
import 'package:law_diary/presentation/splash/bloc/splash_cubit.dart';
import 'package:law_diary/presentation/splash/bloc/splash_state.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocListener<SplashCubit, SplashState>(
        listener: (context, state) {
          if (state is UnAuthenticated) {
            AppNavigator.pushAndRemove(
              context,
              SignInPage(),
            );
          }
          if (state is Authenticated) {
            AppNavigator.pushAndRemove(
              context,
              DiaryPage(),
            );
          }
        },
        child: Center(
          child: Image.asset(
            AppImages.splashImg,
            width: 150,
            height: 150,
          ),
        ),
      ),
    );
  }
}
