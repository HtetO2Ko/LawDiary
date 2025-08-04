import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:law_diary/common/helper/message/display_message.dart';
import 'package:law_diary/common/helper/navigation/app_navigation.dart';
import 'package:law_diary/common/widgets/app_bar.dart';
import 'package:law_diary/core/configs/theme/app_colors.dart';
import 'package:law_diary/domain/book/entities/book.dart';
import 'package:law_diary/presentation/book/bloc/book_detail/book_detail_cubit.dart';
import 'package:law_diary/presentation/book/bloc/book_detail/book_detail_state.dart';
import 'package:law_diary/presentation/book/widgets/book_toolbar.dart';
import 'package:law_diary/presentation/note/widget/custom_embed.dart';

class BookDetailPage extends StatelessWidget {
  final BookEntity book;
  const BookDetailPage({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => BookDetailCubit()..init(book),
      child: BlocConsumer<BookDetailCubit, BookDetailState>(
        listener: (context, state) {
          if (state is UpdateBookSuccess) {
            DisplayMessage.showSnackBar(
              "book-success",
              true,
            );
            AppNavigator.pop(context, value: true);
          } else if (state is UpdateBookError) {
            DisplayMessage.showSnackBar(
              state.message,
              false,
            );
          }
        },
        builder: (context, state) {
          final cubit = context.read<BookDetailCubit>();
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
            body: Column(
              children: [
                Expanded(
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
