part of 'settings_container.dart';

class _ListTileUpdates extends StatelessWidget {
  const _ListTileUpdates();

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text('Updates'.tr(context: context)),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: ValueListenableBuilder<bool>(
                  valueListenable: appSettings.checkForUpdates,
                  builder: (_, autoUpdaterEnabled, child) => SizedBox(
                    width: 400,
                    child: CheckboxListTile(
                        title:
                            Text('Automatic check and download updates'.tr(context: context)),
                        //controlAffinity: ListTileControlAffinity.leading,
                        value: autoUpdaterEnabled,
                        onChanged: (enabled) => appSettings
                            .checkForUpdates.value = enabled ?? false),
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
                padding: const EdgeInsets.all(8.0),
                child: OutlinedButton(
                  child: Text('Check for updates'.tr(context: context)),
                  onPressed: () async {
                    await updaterService.checkForUpdates();
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: ValueListenableBuilder<bool>(
                  valueListenable: updaterService.hasUpdates,
                  builder: (_, hasUpdates, child) => Badge(
                    alignment: AlignmentDirectional.topEnd,
                    offset: const Offset(0, -5),
                    isLabelVisible: hasUpdates,
                    child: child,
                  ),
                  child: SizedBox(
                    width: 125,
                    child: OutlinedButton(
                      child: Text('Restart'.tr(context: context)),
                      onPressed: () {
                        restart();
                      },
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: SizedBox(
                  width: 125,
                  child: OutlinedButton(
                    child: Text('Exit'.tr(context: context)),
                    onPressed: () => exit(0),
                  ),
                ),
              ),
            ],
          ),
          const _UpdaterLabel(),
          ValueListenableBuilder<double?>(
            valueListenable: updaterService.downloadProgress,
            builder: (_, progress, __) => progress == null
                ? Container()
                : LinearProgressIndicator(
                    value: progress < 0 ? null : progress,
                  ),
          ),
          TextButton(
            onPressed: () => ReleaseNotesDialog.show(context: context),
            child: Text('View Release Notes'.tr(context: context)),
          ),
        ],
      ),
    );
  }
}
