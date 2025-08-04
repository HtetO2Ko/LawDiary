import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:image_picker/image_picker.dart';
import 'package:law_diary/common/helper/message/display_message.dart';
import 'package:law_diary/core/configs/theme/app_colors.dart';
import 'package:law_diary/domain/auth/usecases/userdata.dart';
import 'package:law_diary/domain/book/entities/book.dart';
import 'package:law_diary/domain/book/usecases/book.dart';
import 'package:law_diary/presentation/book/bloc/book_detail/book_detail_state.dart';
import 'package:flutter_quill/flutter_quill.dart' as quill;
import 'package:law_diary/service_locator.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';

class BookDetailCubit extends Cubit<BookDetailState> {
  BookDetailCubit() : super(BookDetailInitial());

  late quill.QuillController _quillCtr;
  quill.QuillController get quillCtr => _quillCtr;

  final FocusNode _editorFocusNode = FocusNode();
  FocusNode get editorFocusNode => _editorFocusNode;

  final TextEditingController _titleCtr = TextEditingController();
  TextEditingController get titleCtr => _titleCtr;

  late BookEntity _book;
  BookEntity get book => _book;

  void init(BookEntity book) {
    _quillCtr = quill.QuillController.basic();
    // WidgetsBinding.instance.addPostFrameCallback((_) {
    //   _editorFocusNode.requestFocus();
    // });
    _book = book;
    _titleCtr.text = book.title ?? '';
    _quillCtr.document =
        quill.Document.fromJson(jsonDecode(_book.content ?? '[]'));

    emit(BookDetailInitial());
  }

  Widget _customIcon({
    required IconData icon,
    required void Function()? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 40,
        // color: AppColors.folderBackground,
        color: AppColors.folderBackground,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Center(
          child: Icon(
            icon,
            size: 20,
          ),
        ),
      ),
    );
  }

  void showFormat(BuildContext context) {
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
                _customIcon(
                  icon: Icons.format_align_left,
                  onTap: () =>
                      _quillCtr.formatSelection(Attribute.leftAlignment),
                ),
                _customIcon(
                  icon: Icons.format_align_center,
                  onTap: () =>
                      _quillCtr.formatSelection(Attribute.centerAlignment),
                ),
                _customIcon(
                  icon: Icons.format_align_right,
                  onTap: () =>
                      _quillCtr.formatSelection(Attribute.rightAlignment),
                ),
              ],
            ),
          ],
        ),
      ),
    );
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

  void saveNote(BuildContext context) async {
    emit(UpdateBookLoading());
    final content = _quillCtr.document.toDelta().toJson();
    if (_titleCtr.text.isEmpty) {
      DisplayMessage.showSnackBar("title_can_not_blank", false);
      return;
    }
    final Map<String, dynamic> userData = await sl<UserDataUseCase>().call();
    Map<String, dynamic> updateBook = {
      "userid": userData['userid'],
      "title": _titleCtr.text,
      "content": content,
      "bookID": _book.bookid,
    };
    var returnedData = await sl<UpdateBookUseCase>().call(
      params: updateBook,
    );
    returnedData.fold((error) {
      emit(UpdateBookError(error));
    }, (data) {
      emit(UpdateBookSuccess(data));
    });
  }
}
