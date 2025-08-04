import 'package:flutter/material.dart';
import 'package:law_diary/globals.dart';

class BookToolBar extends StatelessWidget {
  final dynamic cubit;
  const BookToolBar({super.key, required this.cubit});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: screenWidth(context),
      height: 45,
      color: Color(0xFFB2B2B2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          GestureDetector(
            onTap: () => cubit.showFormat(context),
            child: Icon(
              Icons.format_align_center,
              color: Colors.black54,
              size: 30,
            ),
          ),
          GestureDetector(
            onTap: () => cubit.pickImage(),
            child: Icon(
              Icons.photo,
              color: Colors.black54,
              size: 30,
            ),
          ),
          GestureDetector(
            onTap: () => cubit.showColorPicker(context),
            child: Icon(
              Icons.format_color_text,
              color: Colors.black54,
              size: 30,
            ),
          ),
        ],
      ),
    );
  }
}
