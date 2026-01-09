import 'package:flutter/material.dart';
import 'package:awesome_dialog/awesome_dialog.dart';

class CustDialogs {
  
  static void success(BuildContext context, {
    required String title,
    required String message,
    VoidCallback? onOk,
  }) {
    _buildDialog(
      context,
      dialogType: DialogType.success,
      title: title,
      message: message,
      btnOkText: "Continue",
      onOk: onOk,
      animType: AnimType.bottomSlide,
      headerColor: const Color(0xFF4CAF50),
    );
  }

  static void warning(BuildContext context, {
    required String title,
    required String message,
    VoidCallback? onOk,
  }) {
    _buildDialog(
      context,
      dialogType: DialogType.warning,
      title: title,
      message: message,
      btnOkText: "Understood",
      onOk: onOk,
      animType: AnimType.topSlide,
      headerColor: const Color(0xFFFFC107),
    );
  }

  static void error(BuildContext context, {
    required String title,
    required String message,
    VoidCallback? onOk,
  }) {
    _buildDialog(
      context,
      dialogType: DialogType.error,
      title: title,
      message: message,
      btnOkText: "Close",
      onOk: onOk,
      animType: AnimType.leftSlide,
      headerColor: const Color(0xFFD32F2F),
    );
  }

  // Base Builder
  static void _buildDialog(
    BuildContext context, {
    required DialogType dialogType,
    required String title,
    required String message,
    required String btnOkText,
    required AnimType animType,
    required Color headerColor,
    VoidCallback? onOk,
  }) {
    AwesomeDialog(
      context: context,
      dialogType: dialogType,
      animType: animType,
      headerAnimationLoop: false,
      title: title,
      desc: message,
      btnOkText: btnOkText,
      btnOkColor: headerColor,
      dismissOnTouchOutside: false,
      dismissOnBackKeyPress: true,
      buttonsBorderRadius: const BorderRadius.all(Radius.circular(12)),
      titleTextStyle: const TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.bold,
        color: Colors.black87,
      ),
      descTextStyle: const TextStyle(
        fontSize: 16,
        color: Colors.black87,
      ),
      btnOkOnPress: onOk,
    ).show();
  }
}
