import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class YesNoDialog {
  static Future<bool> show({
    required BuildContext context,
    required String title,
    String description = '',
  }) async {
    late AwesomeDialog dialog;
    bool result = false;

    dialog = AwesomeDialog(
      width: 400,
      context: context,
      dialogType: DialogType.question,
      animType: AnimType.bottomSlide,
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              title,
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(description),
          ),
        ],
      ),
      reverseBtnOrder: true,
      btnCancelText: 'No'.tr(context: context),
      btnCancelOnPress: () => result = false,
      btnOkText: 'Yes'.tr(context: context),
      btnOkOnPress: () => result = true,
    );

    await dialog.show();

    return result;
  }
}
