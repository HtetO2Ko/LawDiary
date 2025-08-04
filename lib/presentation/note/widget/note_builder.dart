import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:law_diary/presentation/note/bloc/note_cubit.dart';
import 'package:law_diary/presentation/note/widget/custom_embed.dart';

class NoteBuilder extends StatelessWidget {
  final NoteCubit cubit;
  const NoteBuilder({
    super.key,
    required this.cubit,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: QuillEditor.basic(
        controller: cubit.quillCtr,
        focusNode: cubit.editorFocusNode,
        scrollController: ScrollController(),
        configurations: QuillEditorConfigurations(
          autoFocus: false,
          showCursor: true,
          padding: EdgeInsets.only(left: 20, right: 20, bottom: 20),
          embedBuilders: [
            CustomImageEmbedBuilder(),
          ],
        ),
      ),
    );
  }
}
