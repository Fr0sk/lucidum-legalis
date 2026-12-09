part of 'settings_container.dart';

class _ListTileLanguage extends StatelessWidget {
  const _ListTileLanguage();

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text('Language'.tr(context: context)),
      subtitle: DropdownButton<Locale>(
        value: context.locale,
        items: const [
          DropdownMenuItem(
            value: Locales.en,
            child: Text('English'),
          ),
          DropdownMenuItem(
            value: Locales.pt,
            child: Text('Português'),
          ),
        ],
        onChanged: (newLocale) {
          if (newLocale != null) {
            context.setLocale(newLocale);
          }
        },
      ),
    );
  }
}
