part of 'settings_container.dart';

class _ListTileApplication extends StatelessWidget {
  const _ListTileApplication();

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text('Application'.tr(context: context)),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: ValueListenableBuilder<bool>(
                  valueListenable: appSettings.saveOpenTabs,
                  builder: (_, saveOpenTabs, child) => SizedBox(
                    width: 400,
                    child: CheckboxListTile(
                        title: Text('Save tabs on exit'.tr(context: context)),
                        //controlAffinity: ListTileControlAffinity.leading,
                        value: saveOpenTabs,
                        onChanged: (enabled) =>
                            appSettings.saveOpenTabs.value = enabled ?? false),
                  ),
                ),
              ),
              const Spacer(),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: ValueListenableBuilder<bool>(
                  valueListenable: appSettings.fillEmptyLawsuiteIds,
                  builder: (_, fillEmpty, child) => SizedBox(
                    width: 400,
                    child: CheckboxListTile(
                        title: Text(
                            'Fill empty lawsuit IDs'.tr(context: context)),
                        value: fillEmpty,
                        onChanged: (enabled) =>
                            appSettings.fillEmptyLawsuiteIds.value =
                                enabled ?? false),
                  ),
                ),
              ),
              const Spacer(),
            ],
          ),
        ],
      ),
    );
  }
}
