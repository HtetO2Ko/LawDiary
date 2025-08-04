import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:law_diary/globals.dart';
import 'package:law_diary/presentation/note/bloc/note_cubit.dart';

class CustomImageEmbedBuilder extends EmbedBuilder {
  @override
  String get key => 'image';

  @override
  Widget build(
    BuildContext context,
    QuillController controller,
    Embed node,
    bool readOnly,
    bool inline,
    TextStyle textStyle,
  ) {
    final String imageUrl = node.value.data; // Get image URL

    // Set default width & height (adjust as needed)

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Stack(
        children: [
          GestureDetector(
            onTap: () {
              // Show the preview dialog when the image is tapped
              showDialog(
                context: context,
                builder: (context) => Dialog(
                  backgroundColor: Colors.black,
                  child: InteractiveViewer(
                    panEnabled: true,
                    minScale: 0.1,
                    maxScale: 1.5,
                    child: Image.file(
                      File(imageUrl),
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              );
            },
            child: Image.file(
              File(imageUrl),
              width: screenWidth(context),
              fit: BoxFit.cover,
            ),
          ),
          Positioned(
            right: -10,
            top: -10,
            child: IconButton(
              icon: Icon(
                Icons.close,
                color: Colors.red,
                size: 25,
              ),
              onPressed: () =>
                  context.read<NoteCubit>().removeImage(controller),
            ),
          ),
        ],
      ),
    );
  }
}
