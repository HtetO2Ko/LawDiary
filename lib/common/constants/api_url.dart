class ApiUrl {
  static const baseURL = 'http://192.168.1.235:3000/';


  static const getdeviceidandexpirationdate = 'lawdiary/users/getdeviceidandexpirationdate/';
  static const signIn = 'lawdiary/users/login';
  static const signUp = 'lawdiary/users/register';
  static const getAllPlans = 'lawdiary/subscriptionplan/getallsubscriptionplan';
  static const changePW = "lawdiary/users/changepw";
  static const refreshToken = "lawdiary/users/refreshtoken";
  static const createDiary = "lawdiary/diaries/creatediary";
  static const updateDiary = "lawdiary/diaries/updatediary/";
  static const getAllDiaries = 'lawdiary/diaries/getdiariesbyfilter';
  static const getDiaryHistory =
      'lawdiary/diaryhistory/getdiaryhistory/diaryid/';
  static const createBook = "lawdiary/lawbooks/createbook";
  static const getAllBooks = 'lawdiary/lawbooks/getallbooks/userid/';
  static const updatebook = "lawdiary/lawbooks/updatebook/";
  static const deletebook = "lawdiary/lawbooks/deletebook/";
}
