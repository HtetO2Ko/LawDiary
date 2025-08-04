import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_advanced_drawer/flutter_advanced_drawer.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:law_diary/common/widgets/app_bar.dart';
import 'package:law_diary/common/widgets/custom_drawer.dart';
import 'package:law_diary/common/widgets/display_error.dart';
import 'package:law_diary/common/widgets/loading.dart';
import 'package:law_diary/core/configs/theme/app_colors.dart';
import 'package:law_diary/core/configs/theme/app_text_styles.dart';
import 'package:law_diary/globals.dart';
import 'package:law_diary/presentation/book/bloc/book/book_cubit.dart';
import 'package:law_diary/presentation/book/bloc/book/book_state.dart';
import 'package:law_diary/presentation/drawer/bloc/drawer_cubit.dart';
import 'package:law_diary/presentation/drawer/bloc/drawer_state.dart';

class BookPage extends StatelessWidget {
  const BookPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => BookCubit()..getBookList(),
      child: BlocBuilder<DrawerCubit, DrawerState>(
        builder: (context, drawerState) {
          return CustomDrawer(
            child: Scaffold(
              appBar: BasicAppbar(
                title: Text("book".tr()),
                hideBack: true,
                leading: InkWell(
                  onTap: handleMenuButtonPressed,
                  child: ValueListenableBuilder<AdvancedDrawerValue>(
                    valueListenable: advancedDrawerController,
                    builder: (_, value, __) {
                      return AnimatedSwitcher(
                        duration: Duration(milliseconds: 250),
                        child: Icon(
                          value.visible ? Icons.clear : Icons.menu,
                          key: ValueKey<bool>(value.visible),
                        ),
                      );
                    },
                  ),
                ),
              ),
              body: BlocBuilder<BookCubit, BookState>(
                builder: (context, state) {
                  if (state is BookListLoading) {
                    return Loading();
                  }

                  if (state is BookListLoaded) {
                    return Padding(
                      padding: const EdgeInsets.only(left: 20, right: 20),
                      child: GridView.builder(
                        shrinkWrap: true,
                        itemCount: state.bookList.length,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 15,
                          mainAxisSpacing: 15,
                          childAspectRatio: 2,
                        ),
                        itemBuilder: (context, index) {
                          final book = state.bookList[index];
                          return GestureDetector(
                            onLongPress: () => context
                                .read<BookCubit>()
                                .deleteBook(context, book),
                            onTap: () => context
                                .read<BookCubit>()
                                .gotoDetail(context, book),
                            child: Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: AppColors.folderBackground,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Icon(Icons.folder,
                                      size: 18, color: AppColors.primary),
                                  SizedBox(width: 10),
                                  Expanded(
                                    child: Text(
                                      book.title ?? "",
                                      maxLines: 3,
                                      overflow: TextOverflow.ellipsis,
                                      style: AppTextStyles.bodyTextStyle,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    );
                  }
                  if (state is FailureLoadBookList) {
                    return DisplayError(errorMessage: state.errorMessage);
                  }
                  return Container();
                },
              ),
              floatingActionButton: GestureDetector(
                onTap: () => context.read<BookCubit>().createBook(context),
                child: Container(
                  height: 50,
                  width: 50,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(50),
                    color: AppColors.tableBody,
                  ),
                  child: Center(
                    child: Icon(
                      Icons.add,
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  // PopupMenuItem _buildPopupMenuItem(String title, IconData iconData) {
  //   return PopupMenuItem(
  //     child: Row(
  //       children: [
  //         Icon(
  //           iconData,
  //           color: Colors.black,
  //         ),
  //         Text(title),
  //       ],
  //     ),
  //   );
  // }
}
