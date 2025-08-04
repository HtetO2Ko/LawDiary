import 'package:law_diary/data/dairies/models/diary_history.dart';
import 'package:law_diary/domain/diary/entities/diary_history.dart';

class DiaryHistoryMapper {
  static DiaryHistoryEntity toEntity(DiaryHistoryModel diary) {
    return DiaryHistoryEntity(
      historyid: diary.historyid,
      diaryid: diary.diaryid,
      userid: diary.userid,
      previousdate: diary.previousdate,
      causenum: diary.causenum,
      casetype: diary.casetype,
      clientname: diary.clientname,
      todo: diary.todo,
      action: diary.action,
      casedocfile: diary.casedocfile,
      appointment: diary.appointment,
    );
  }
}
