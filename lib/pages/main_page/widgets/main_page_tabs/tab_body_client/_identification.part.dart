part of 'tab_body_client.dart';

class _Identification extends StatelessWidget {
  final TextEditingController idNumberController;
  final TextEditingController taxNumberController;
  final TextEditingController civilStatusController;
  final ClientType type;
  final bool readOnly;

  const _Identification(
      {required this.idNumberController,
      required this.taxNumberController,
      required this.civilStatusController,
      required this.readOnly,
      required this.type});

  @override
  Widget build(BuildContext context) {
    return TitledCard(
      titleText: 'Identification'.tr(context: context),
      child: type == ClientType.person
          ? Row(
              children: [
                if (type == ClientType.person)
                  FlexibleTextField(
                    controller: idNumberController,
                    readOnly: readOnly,
                    labelText: 'ID Number'.tr(context: context),
                  ),
                FlexibleTextField(
                  controller: taxNumberController,
                  readOnly: readOnly,
                  labelText: 'Tax Number'.tr(context: context),
                  numberOnly: true,
                ),
                FlexibleTextField(
                  controller: civilStatusController,
                  readOnly: readOnly,
                  labelText: 'Civil Status'.tr(context: context),
                ),
              ],
            )
          : Row(
              children: [
                FlexibleTextField(
                  controller: taxNumberController,
                  readOnly: readOnly,
                  labelText: 'Tax Number Company'.tr(context: context),
                  numberOnly: true,
                ),
              ],
            ),
    );
  }
}
