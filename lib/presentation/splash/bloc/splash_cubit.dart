import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:law_diary/domain/auth/usecases/is_logged_in.dart';
import 'package:law_diary/presentation/splash/bloc/splash_state.dart';
import 'package:law_diary/service_locator.dart';

class SplashCubit extends Cubit<SplashState> {
  SplashCubit() : super(DisplaySplash());

  void appStarted() async {
    await Future.delayed(Duration(seconds: 2));
    bool isLoggedIn = await sl<IsLoggedInUseCase>().call();
    if (isLoggedIn) {
      emit(Authenticated());
    } else {
      emit(UnAuthenticated());
    }
  }
}
