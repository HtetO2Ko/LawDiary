import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:law_diary/common/helper/navigation/app_navigation.dart';
import 'package:law_diary/common/widgets/app_bar.dart';
import 'package:law_diary/core/configs/theme/app_colors.dart';
import 'package:law_diary/presentation/note/bloc/note_cubit.dart';
import 'package:law_diary/presentation/note/bloc/note_state.dart';
import 'package:law_diary/presentation/note/widget/note_builder.dart';
import 'package:law_diary/presentation/note/widget/note_toolbar.dart';

class Note extends StatelessWidget {
  final Map<String, dynamic> editNote;
  final bool readOnly;
  const Note({
    super.key,
    required this.editNote,
    this.readOnly = false,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => NoteCubit()..init(editNote, readOnly),
      child: BlocBuilder<NoteCubit, NoteState>(
        builder: (context, state) {
          final NoteCubit cubit = context.read<NoteCubit>();
          return Scaffold(
            appBar: BasicAppbar(
              title: _buildTitleTextfield(ctr: cubit.titleCtr),
              hideBack: false,
              leading: IconButton(
                icon: Icon(Icons.arrow_back_ios, color: AppColors.primary),
                onPressed: () => AppNavigator.pop(context),
              ),
              action: readOnly
                  ? Container()
                  : GestureDetector(
                      onTap: () => cubit.saveNote(context),
                      child: Container(
                        height: 50,
                        width: 50,
                        margin: EdgeInsets.only(left: 10),
                        child: Center(
                          child: Icon(
                            Icons.check,
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                    ),
            ),
            body: GestureDetector(
              onTap: () => WidgetsBinding.instance.addPostFrameCallback((_) {
                cubit.editorFocusNode.requestFocus();
              }),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  NoteBuilder(
                    cubit: cubit,
                  ),
                  readOnly ? Container() : NoteToolbar(cubit: cubit),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildTitleTextfield({required TextEditingController ctr}) {
    return TextField(
      controller: ctr,
      decoration: InputDecoration(
        hintText: "Title...",
        border: UnderlineInputBorder(borderSide: BorderSide.none),
      ),
    );
  }
}
