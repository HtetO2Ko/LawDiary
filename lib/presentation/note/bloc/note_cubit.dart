import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';
import 'package:image_picker/image_picker.dart';
import 'package:law_diary/common/helper/message/display_message.dart';
import 'package:law_diary/common/helper/navigation/app_navigation.dart';
import 'package:law_diary/core/configs/theme/app_colors.dart';
import 'package:law_diary/presentation/note/bloc/note_state.dart';
import 'package:flutter_quill/flutter_quill.dart' as quill;
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';

class NoteCubit extends Cubit<NoteState> {
  NoteCubit() : super(NoteInitial());
  int _selectedFormat = 0;

  final TextEditingController _titleCtr = TextEditingController();
  TextEditingController get titleCtr => _titleCtr;
  late quill.QuillController _quillCtr;
  quill.QuillController get quillCtr => _quillCtr;

  final FocusNode _editorFocusNode = FocusNode();
  FocusNode get editorFocusNode => _editorFocusNode;

  void init(Map<String, dynamic> editNote, bool readOnly) {
    _quillCtr = quill.QuillController.basic();

    _quillCtr.readOnly = readOnly;

    if (editNote.isNotEmpty) {
      _titleCtr.text = editNote['title'];
      _quillCtr.document =
          quill.Document.fromJson(jsonDecode(editNote["list"]));
    } else {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _editorFocusNode.requestFocus();
      });
    }
    emit(NoteInitial());
  }

  void pickImage() async {
    ImagePicker picker = ImagePicker();

    final XFile? pickedFile =
        await picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      // _image = File(pickedFile.path);
      _editorFocusNode.unfocus();
      int index = _quillCtr.selection.baseOffset;
      _quillCtr.document.insert(
        index,
        quill.BlockEmbed.image(
          pickedFile.path,
        ),
      );
      _quillCtr.document.insert(index + 1, "\n");
    }

    emit(Loaded());
  }

  void removeImage(quill.QuillController controller) {
    final position = controller.selection.baseOffset;
    const length = 1;
    final textSelection = TextSelection.collapsed(offset: position);
    controller.replaceText(
      position,
      length,
      '',
      textSelection,
    );
    emit(Loaded());
  }

  void Function(Color)? changeColor(Color? color) {
    if (color != null) {
      final String hexString =
          '0x${color.value.toRadixString(16).toUpperCase()}';
      final String onlyHexColor = "#${hexString.substring(4)}";
      final selection = _quillCtr.selection;
      _quillCtr.formatText(
        selection.start,
        selection.end - selection.start,
        quill.ColorAttribute(onlyHexColor),
      );
    }
    return null;
  }

  void showColorPicker(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          titlePadding: const EdgeInsets.all(0),
          contentPadding: const EdgeInsets.all(0),
          shape: RoundedRectangleBorder(
            borderRadius: MediaQuery.of(context).orientation ==
                    Orientation.portrait
                ? const BorderRadius.vertical(
                    top: Radius.circular(500),
                    bottom: Radius.circular(100),
                  )
                : const BorderRadius.horizontal(right: Radius.circular(500)),
          ),
          content: SingleChildScrollView(
            child: HueRingPicker(
              pickerColor: Colors.black,
              onColorChanged: changeColor,
              enableAlpha: false,
              displayThumbColor: true,
            ),
          ),
        );
      },
    );
  }

  Widget _customText({
    required String text,
    required double fontSize,
    required FontWeight fontWeight,
    required int index,
    required void Function()? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 40,
        // color: AppColors.folderBackground,
        color: index == _selectedFormat
            ? Color(0xFFE3C6A5)
            : AppColors.folderBackground,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              fontSize: fontSize,
              color: AppColors.primary,
              fontWeight: fontWeight,
            ),
          ),
        ),
      ),
    );
  }

  void showFormat(BuildContext context) {
    _selectedFormat = 1;
    showMaterialModalBottomSheet(
      context: context,
      builder: (context) => Container(
        height: 100,
        color: AppColors.tableBody,
        child: Column(
          children: [
            GestureDetector(
              onTap: () {},
              child: Align(
                alignment: Alignment.centerRight,
                child: Icon(
                  Icons.check,
                  color: AppColors.primary,
                ),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _customText(
                  text: "Title",
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                  index: 1,
                  onTap: () {
                    _selectedFormat = 1;
                    emit(Loaded());
                  },
                ),
                _customText(
                  text: "SubTitle",
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  index: 2,
                  onTap: () {
                    _selectedFormat = 2;
                    emit(Loaded());
                  },
                ),
                _customText(
                  text: "Text",
                  fontSize: 15,
                  fontWeight: FontWeight.normal,
                  index: 3,
                  onTap: () {
                    _selectedFormat = 3;
                    emit(Loaded());
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void saveNote(BuildContext context) {
    final content = _quillCtr.document.toDelta().toJson();
    if (_titleCtr.text.isEmpty) {
      DisplayMessage.showSnackBar("title_can_not_blank", false);
      return;
    }
    Map<String, dynamic> list = {
      "title": _titleCtr.text,
      "list": jsonEncode(content),
    };
    AppNavigator.pop(context, value: jsonEncode(list));
  }
}
