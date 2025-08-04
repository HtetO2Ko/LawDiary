import 'package:flutter/material.dart';
import 'package:law_diary/common/constants/app_constants.dart';
import 'package:law_diary/common/constants/table_header_type.dart';
import 'package:law_diary/common/widgets/table/generic_table_header.dart';

class DiaryTableHeaders extends StatelessWidget {
  final TableHeaderType type;

  const DiaryTableHeaders({super.key, required this.type});

  @override
  Widget build(BuildContext context) {
    return GenericTableHeader(
      headers: _getHeaders(type),
    );
  }

  List<HeaderConfig> _getHeaders(TableHeaderType type) {
    switch (type) {
      case TableHeaderType.diary:
        return [
          HeaderConfig(
            txt: 'case-no',
            borderRadius: BorderRadius.only(
                topLeft: Radius.circular(AppConstants.defaultBorderRadius)),
          ),
          HeaderConfig(txt: 'case-type'),
          HeaderConfig(txt: 'client'),
          HeaderConfig(txt: 'pre-date'),
          HeaderConfig(txt: 'action'),
          HeaderConfig(txt: 'to-do'),
          HeaderConfig(
            txt: "appointment-date",
            borderRadius: BorderRadius.only(
                topRight: Radius.circular(AppConstants.defaultBorderRadius)),
            width: 250,
          ),
        ];
      case TableHeaderType.history:
        return [
          HeaderConfig(
            txt: 'pre-date',
            borderRadius: BorderRadius.only(
                topLeft: Radius.circular(AppConstants.defaultBorderRadius)),
          ),
          HeaderConfig(txt: 'action'),
          HeaderConfig(
            txt: "appointment-date",
            width: 250,
          ),
          HeaderConfig(
            txt: 'to-do',
            borderRadius: BorderRadius.only(
                topRight: Radius.circular(AppConstants.defaultBorderRadius)),
          ),
        ];
    }
  }
}
