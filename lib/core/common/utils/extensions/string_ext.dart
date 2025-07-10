import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:perfect_wedding_planner/index.dart';
import 'package:mime/mime.dart';

extension StringExt on String? {
  void showToast({Toast? toastLength}) {
    if ((this ?? '').isNotEmpty) {
      Fluttertoast.showToast(
        msg: this!,
        backgroundColor: Color(0xFF515151),
        textColor: Colors.white,
        toastLength: toastLength,
      );
    }
  }

  void showSnackBar({bool isError = false}) {
    if (this != null && (this?.isNotEmpty ?? false)) {
      SnackBarHelper.instance.show(this ?? '');
    }
  }

  /*Use as followings
  String template = "Hello %s, you have %s unread messages.";
  String formatted = template.format(["User Name", 5]);*/
  String format(List<dynamic> arguments) {
    // Use 'this' directly as the base string
    String result = this ?? '';

    // Replace all occurrences of '%s' with arguments, up to the number of arguments provided
    for (var argument in arguments) {
      if (!result.contains("%s")) {
        break; // Exit early if no more placeholders are found
      }
      result = result.replaceFirst("%s", argument?.toString() ?? '');
    }

    return result;
  }

  String capitalize() {
    final value = this ?? '';
    if (value.isEmpty) return value;
    return value[0].toUpperCase() + value.substring(1);
  }

  String capitalizeFirst() {
    final value = this ?? '';
    if (value.isEmpty) return value;
    return value[0].toUpperCase() + value.substring(1);
  }

  String capitalizeEachWord() {
    final value = this ?? '';
    return value
        .split(' ')
        .map(
          (word) => word.isNotEmpty
              ? word[0].toUpperCase() + word.substring(1).toLowerCase()
              : '',
        )
        .join(' ');
  }

  String getShortName() {
    final parts = (this ?? '').trim().split(' ');
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    } else if (parts.isNotEmpty && parts[0].isNotEmpty) {
      return parts[0].substring(0, 2).toUpperCase();
    } else {
      return '';
    }
  }

  String get firstName {
    final parts = (this ?? '').trim().split(RegExp(r'\s+'));
    return parts.isNotEmpty ? parts.first : '';
  }

  String get lastName {
    final parts = (this ?? '').trim().split(RegExp(r'\s+'));
    if (parts.length >= 2) {
      return parts.last;
    }
    return '';
  }

  bool get isLocalFile {
    return this != null &&
        !this!.startsWith('http://') &&
        !this!.startsWith('https://');
  }


  bool isImageFile() {
    final mimeType = lookupMimeType(this ?? '');
    return mimeType != null && mimeType.startsWith('image/');
  }

  bool isPdfFile() {
    final mimeType = lookupMimeType(this ?? '');
    return mimeType == 'application/pdf';
  }


  Uri toGoogleDocUri() {
    return Uri.parse('https://docs.google.com/gview?embedded=true&url=$this');
  }
}
