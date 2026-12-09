part of 'tab_body_client.dart';

class _AddressCard extends StatelessWidget {
  final TextEditingController streetController;
  final TextEditingController zipCodeController;
  final TextEditingController cityController;
  final ClientType type;
  final bool readOnly;

  const _AddressCard(
      {required this.streetController,
      required this.zipCodeController,
      required this.cityController,
      required this.readOnly,
      required this.type});

  @override
  Widget build(BuildContext context) {
    return TitledCard(
      titleText:
          type == ClientType.company ? 'Headquarters'.tr(context: context) : 'Address'.tr(context: context),
      child: Column(
        children: [
          Row(
            children: [
              FlexibleTextField(
                controller: streetController,
                readOnly: readOnly,
                labelText: 'Street'.tr(context: context),
              ),
            ],
          ),
          Row(
            children: [
              FlexibleTextField(
                controller: zipCodeController,
                readOnly: readOnly,
                labelText: 'Zip Code'.tr(context: context),
              ),
              FlexibleTextField(
                controller: cityController,
                readOnly: readOnly,
                labelText: 'City'.tr(context: context),
              ),
            ],
          )
        ],
      ),
    );

    /*
    GridView.count(
        crossAxisCount: 2,
        children: [
          FlexibleTextField(
            controller: streetController,
            readOnly: readOnly,
            labelText: 'Street'.tr(context: context),
          ),
          FlexibleTextField(
            controller: zipCodeController,
            readOnly: readOnly,
            labelText: 'Zip Code'.tr(context: context),
          ),
          FlexibleTextField(
            controller: cityController,
            readOnly: readOnly,
            labelText: 'City'.tr(context: context),
          ),
          FlexibleTextField(
            controller: countyController,
            readOnly: readOnly,
            labelText: 'County'.tr(context: context),
          ),
        ],
      ),
    Column(
        children: [
          Row(
            children: [
              FlexibleTextField(
                controller: streetController,
                readOnly: readOnly,
                labelText: 'Street'.tr(context: context),
              ),
              FlexibleTextField(
                controller: zipCodeController,
                readOnly: readOnly,
                labelText: 'Zip Code'.tr(context: context),
              ),
            ],
          ),
          Row(
            children: [
              FlexibleTextField(
                controller: cityController,
                readOnly: readOnly,
                labelText: 'City'.tr(context: context),
              ),
              FlexibleTextField(
                controller: countyController,
                readOnly: readOnly,
                labelText: 'County'.tr(context: context),
              ),
            ],
          )
        ],
      ),
    */
  }
}
