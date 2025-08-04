import 'package:get_it/get_it.dart';
import 'package:law_diary/core/network/dio_client.dart';
import 'package:law_diary/data/auth/repositories/auth.dart';
import 'package:law_diary/data/auth/sources/auth_api_service.dart';
import 'package:law_diary/data/book/repositories/book.dart';
import 'package:law_diary/data/book/source/book_api_service.dart';
import 'package:law_diary/data/dairies/repositories/diary.dart';
import 'package:law_diary/data/dairies/sources/diary_api_service.dart';
import 'package:law_diary/data/subscriptionplan/repositories/subscriptionplan.dart';
import 'package:law_diary/data/subscriptionplan/source/subscriptionplan_api_service.dart';
import 'package:law_diary/domain/auth/repositories/auth.dart';
import 'package:law_diary/domain/auth/usecases/changepw.dart';
import 'package:law_diary/domain/auth/usecases/deviceid.dart';
import 'package:law_diary/domain/auth/usecases/is_logged_in.dart';
import 'package:law_diary/domain/auth/usecases/signin.dart';
import 'package:law_diary/domain/auth/usecases/signup.dart';
import 'package:law_diary/domain/auth/usecases/token.dart';
import 'package:law_diary/domain/auth/usecases/userdata.dart';
import 'package:law_diary/domain/book/repositories/book.dart';
import 'package:law_diary/domain/book/usecases/book.dart';
import 'package:law_diary/domain/diary/repositories/diary.dart';
import 'package:law_diary/domain/diary/usecases/create_update_diary.dart';
import 'package:law_diary/domain/diary/usecases/get_diary_history.dart';
import 'package:law_diary/domain/diary/usecases/get_diary_list.dart';
import 'package:law_diary/domain/subscriptionplan/repositories/subscriptionplan.dart';
import 'package:law_diary/domain/subscriptionplan/usecases/subscriptionplan.dart';

final sl = GetIt.instance;

void setupServiceLocator() {
  sl.registerSingleton<DioClient>(DioClient());

  // Services
  sl.registerSingleton<SubScriptionPlanApiService>(SubScriptionPlanApiServiceImpl());
  sl.registerSingleton<AuthApiService>(AuthApiServiceImpl());
  sl.registerSingleton<DiaryApiService>(DiaryApiServiceImpl());
  sl.registerSingleton<BookApiService>(BookApiServiceImpl());

  // Repositories
  sl.registerSingleton<SubScriptionPlanRepository>(SubScriptionPlanRepositoryImpl());
  sl.registerSingleton<AuthRepository>(AuthRepositoryImpl());
  sl.registerSingleton<DiaryRepository>(DiaryRepositoryImpl());
  sl.registerSingleton<BookRepository>(BookRepositoryImpl());

  // Usecases
  sl.registerSingleton<GetPlansListUseCase>(GetPlansListUseCase());
  sl.registerSingleton<SignUpUseCase>(SignUpUseCase());
  sl.registerSingleton<SignInUseCase>(SignInUseCase());
  sl.registerSingleton<ChangePwUseCase>(ChangePwUseCase());
  sl.registerSingleton<IsLoggedInUseCase>(IsLoggedInUseCase());
  sl.registerSingleton<UserDataUseCase>(UserDataUseCase());
  sl.registerSingleton<DeviceIDUseCase>(DeviceIDUseCase());
  sl.registerSingleton<CheckDeviceIDUseCase>(CheckDeviceIDUseCase());
  sl.registerSingleton<TokenUseCase>(TokenUseCase());
  sl.registerSingleton<GetDiaryListUseCase>(GetDiaryListUseCase());
  sl.registerSingleton<GetDiaryListFilterUseCase>(GetDiaryListFilterUseCase());
  sl.registerSingleton<GetDiaryHistoryUseCase>(GetDiaryHistoryUseCase());
  sl.registerSingleton<CreateDiaryUseCase>(CreateDiaryUseCase());
  sl.registerSingleton<UpdateDiaryUseCase>(UpdateDiaryUseCase());
  sl.registerSingleton<CreateBookUseCase>(CreateBookUseCase());
  sl.registerSingleton<GetBookListUseCase>(GetBookListUseCase());
  sl.registerSingleton<UpdateBookUseCase>(UpdateBookUseCase());
  sl.registerSingleton<DeleteBookUseCase>(DeleteBookUseCase());
}
