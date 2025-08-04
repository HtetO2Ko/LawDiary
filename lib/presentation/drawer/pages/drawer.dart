import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:law_diary/common/helper/navigation/app_navigation.dart';
import 'package:law_diary/common/widgets/dialogs/sign_out_dialog.dart';
import 'package:law_diary/core/configs/theme/app_colors.dart';
import 'package:law_diary/core/network/storage_utils.dart';
import 'package:law_diary/globals.dart';
import 'package:law_diary/presentation/auth/pages/changepw.dart';
import 'package:law_diary/presentation/auth/pages/signin.dart';
import 'package:law_diary/presentation/book/pages/book.dart';
import 'package:law_diary/presentation/diary/pages/diary.dart';
import 'package:law_diary/presentation/drawer/bloc/drawer_cubit.dart';
import 'package:law_diary/presentation/drawer/bloc/drawer_state.dart';

class DrawerPage extends StatelessWidget {
  const DrawerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DrawerCubit, DrawerState>(builder: (context, state) {
      if (state is Lang) {
        return SafeArea(
          child: Column(
            children: [
              FutureBuilder<Widget>(
                future: _accWidget(context),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.done) {
                    return snapshot.data ?? Container();
                  } else {
                    return CircularProgressIndicator();
                  }
                },
              ),
              _drawWidget(
                onTap: () {
                  advancedDrawerController.hideDrawer();
                  AppNavigator.pushReplacement(context, DiaryPage());
                },
                icon: Icons.home,
                txt: 'diary',
              ),
              _drawWidget(
                onTap: () {
                  advancedDrawerController.hideDrawer();
                  AppNavigator.pushReplacement(context, BookPage());
                },
                icon: Icons.menu_book,
                txt: 'book',
              ),
              _drawWidget(
                onTap: () {
                  advancedDrawerController.hideDrawer();
                  AppNavigator.pushReplacement(context, ChangePasswordPage());
                },
                icon: Icons.lock,
                txt: 'change-psw',
              ),
              _drawWidget(
                onTap: () {},
                icon: Icons.lock,
                txt: 'forgot-psw',
              ),
              _langWidget(context, state),
              SizedBox(
                height: 10,
              ),
              _drawWidget(
                onTap: () {
                  showDialog(
                    context: context,
                    barrierDismissible: false,
                    builder: (_) => SignOutDialog(
                      needCancel: true,
                      signOutText: 'sure-to-sign-out',
                      onConfirm: () {
                        advancedDrawerController.hideDrawer();
                        StorageUtils.clrAll();
                        AppNavigator.pushAndRemove(context, SignInPage());
                      },
                    ),
                  );
                },
                icon: Icons.logout,
                txt: 'sign-out',
              ),
            ],
          ),
        );
      }
      return Container();
    });
  }

  Future<Widget> _accWidget(BuildContext context) async {
    Map<String, dynamic> userData =
        await context.read<DrawerCubit>().getUserData();
    return UserAccountsDrawerHeader(
      accountName: Text(
        userData['name'],
        style: TextStyle(
          fontSize: 16,
          color: AppColors.primary,
        ),
      ),
      accountEmail: Text(
        userData['phone'],
        style: TextStyle(
          fontSize: 13,
          color: AppColors.primary,
        ),
      ),
      currentAccountPicture: GestureDetector(
        onTap: () {},
        child: CircleAvatar(
          child: ClipOval(
            child: Text(
              userData['name'].toString().substring(0, 1).toUpperCase(),
              style: TextStyle(
                fontSize: 20,
                color: AppColors.primary,
              ),
            ),
          ),
        ),
      ),
      decoration: BoxDecoration(
        color: AppColors.drawerBackground,
      ),
    );
  }

  Widget _drawWidget({
    required void Function() onTap,
    required IconData icon,
    required String txt,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.only(left: 15, top: 10, bottom: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Icon(
              icon,
              color: AppColors.primary,
              size: 23,
            ),
            SizedBox(
              width: 15,
            ),
            Text(
              '$txt'.tr(),
              style: TextStyle(
                fontSize: 15,
                color: AppColors.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _langWidget(BuildContext context, Lang state) {
    return Container(
      padding: const EdgeInsets.only(left: 15, right: 15, top: 10),
      height: 40,
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: AppColors.primary,
          ),
        ),
      ),
      child: DropdownButton(
        isDense: true,
        isExpanded: true,
        iconSize: 30,
        value: state.currentLang,
        items: const [
          DropdownMenuItem(
            value: "en",
            child: Text("English"),
          ),
          DropdownMenuItem(
            value: "my",
            child: Text("Myanmar"),
          ),
        ],
        onChanged: (String? value) {
          if (value != null) {
            context.read<DrawerCubit>().changeLanguage(value, context);
          }
        },
      ),
    );
  }
}
