import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:law_diary/common/helper/message/display_message.dart';
import 'package:law_diary/common/helper/navigation/app_navigation.dart';
import 'package:law_diary/common/widgets/app_bar.dart';
import 'package:law_diary/common/widgets/loading.dart';
import 'package:law_diary/core/configs/theme/app_colors.dart';
import 'package:law_diary/presentation/book/bloc/create_book/create_book_cubit.dart';
import 'package:law_diary/presentation/book/bloc/create_book/create_book_state.dart';
import 'package:law_diary/presentation/book/widgets/book_toolbar.dart';
import 'package:law_diary/presentation/note/widget/custom_embed.dart';

class CreateBookPage extends StatelessWidget {
  const CreateBookPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CreateBookCubit()..init(),
      child: BlocConsumer<CreateBookCubit, CreateBookState>(
        listener: (context, state) {
          if (state is CreateBookSuccess) {
            DisplayMessage.showSnackBar(
              "book-success",
              true,
            );
            AppNavigator.pop(context, value: true);
          } else if (state is CreateBookError) {
            DisplayMessage.showSnackBar(
              state.message,
              false,
            );
          }
        },
        builder: (context, state) {
          final cubit = context.read<CreateBookCubit>();
          return Scaffold(
            appBar: BasicAppbar(
              title: _buildTitleTextfield(ctr: cubit.titleCtr),
              hideBack: false,
              leading: IconButton(
                icon: Icon(Icons.arrow_back_ios, color: AppColors.primary),
                onPressed: () => AppNavigator.pop(context),
              ),
              action: GestureDetector(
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
            body: state is CreateBookLoading
                ? Loading()
                : Column(
                    children: [
                      Expanded(
                        child: QuillEditor.basic(
                          controller: cubit.quillCtr,
                          focusNode: cubit.editorFocusNode,
                          scrollController: ScrollController(),
                          configurations: QuillEditorConfigurations(
                            autoFocus: false,
                            showCursor: true,
                            padding: EdgeInsets.only(
                                left: 20, right: 20, bottom: 20),
                            embedBuilders: [
                              CustomImageEmbedBuilder(),
                            ],
                          ),
                        ),
                      ),
                      BookToolBar(cubit: cubit),
                    ],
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
