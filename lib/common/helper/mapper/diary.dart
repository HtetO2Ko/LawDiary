import 'package:law_diary/data/dairies/models/diary.dart';
import 'package:law_diary/domain/diary/entities/diary.dart';

class DiaryMapper {
  static DiaryEntity toEntity(DiaryModel diary) {
    return DiaryEntity(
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
      status: diary.status,
    );
  }
}
