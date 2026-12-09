import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:lucidum_legalis/widgets/password_form_field.dart';

class UnlockDbDialog {
  static Future<String?> show(BuildContext context) async {
    final controller = TextEditingController();
    late AwesomeDialog dialog;
    String? result;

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
              'Database Locked'.tr(context: context),
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text('Enter the password to unlock the database:'.tr(context: context)),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(8, 0, 8, 0),
            child: PasswordFormField(
              autofocus: true,
              controller: controller,
              decoration: InputDecoration(labelText: 'Password'.tr(context: context)),
              onFieldSubmitted: (value) {
                result = value;
                dialog.dismiss();
              },
            ),
          )
        ],
      ),
      btnCancelText: 'Leave'.tr(context: context),
      btnCancelOnPress: () => result = null,
      btnOkText: 'Unlock'.tr(context: context),
      btnOkOnPress: () => result = controller.text,
    );

    await dialog.show();

    return result;
  }
}
