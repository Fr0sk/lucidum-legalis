import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:lucidum_legalis/data/match.dart';
import 'package:lucidum_legalis/database/user_database.dart';
import 'package:lucidum_legalis/pages/main_page/omnibox/omnibox_list_tile_base.dart';
import 'package:lucidum_legalis/utils/constants.dart';
import 'package:lucidum_legalis/utils/utils.dart';
import 'package:lucidum_legalis/widgets/matched_text.dart';

class OmniboxListTileClientFolder extends OmniboxListTileBase {
  final String folder;
  final Client client;
  final List<StringMatch> folderMatches;
  final List<StringMatch> clientNameMatches;
  final void Function()? onOpenInExplorer;

  OmniboxListTileClientFolder({
    super.key,
    required this.client,
    required this.folder,
    super.onPressed,
    this.onOpenInExplorer,
    this.folderMatches = const [],
    this.clientNameMatches = const [],
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: selected,
      builder: (_, isSelected, child) => ListTile(
        leading: AppIcons.folderColored,
        title: MatchedText(
          text: folder,
          matches: folderMatches,
        ),
        trailing: SizedBox(
          height: double.infinity,
          child: Tooltip(
            message: 'Open folder in explorer'.tr(context: context),
            child: OutlinedButton(
                onPressed: onOpenInExplorer,
                child: AppIcons.folderOpenColored),
          ),
        ),
        subtitle: child,
        onTap: onPressed,
        tileColor: isSelected ? Colors.blue[100] : null,
      ),
      child: Row(
        children: [
          IconTheme(
            data: IconThemeData(
              color: Theme.of(context).disabledColor,
              size: 16,
            ),
            child: IconUtils.clientIcon(client.type),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 2),
            child: MatchedText(
              text: client.name,
              matches: clientNameMatches,
            ),
          ),
        ],
      ),
    );
  }
}
