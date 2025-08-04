import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:law_diary/core/configs/theme/app_colors.dart';
import 'package:law_diary/core/configs/theme/app_theme.dart';
import 'package:law_diary/presentation/auth/bloc/signin/signin_cubit.dart';
import 'package:law_diary/presentation/auth/bloc/signup/signup_cubit.dart';
import 'package:law_diary/presentation/drawer/bloc/drawer_cubit.dart';
import 'package:law_diary/presentation/splash/bloc/splash_cubit.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:law_diary/presentation/splash/pages/splash.dart';
import 'package:law_diary/presentation/subscriptonplan/bloc/subscriptionplan_cubit.dart';

GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: AppColors.background,
      ),
    );
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => SplashCubit()..appStarted()),
        BlocProvider(create: (_) => DrawerCubit(context)),
        BlocProvider(create: (_) => SignInCubit()),
        BlocProvider(create: (_) => SignUpCubit()),
        BlocProvider(
          create: (_) => SubScriptionPlanCubit()..getPlanList()
        ),
      ],
      child: MaterialApp(
        builder: FToastBuilder(),
        navigatorKey: navigatorKey,
        debugShowCheckedModeBanner: false,
        theme: AppTheme.appTheme,
        title: '',
        localizationsDelegates: context.localizationDelegates,
        supportedLocales: context.supportedLocales,
        locale: context.locale,
        home: SplashPage(),
      ),
    );
  }
}
