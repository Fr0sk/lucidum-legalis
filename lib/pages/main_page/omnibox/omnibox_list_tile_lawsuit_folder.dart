import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:lucidum_legalis/data/match.dart';
import 'package:lucidum_legalis/database/user_database.dart';
import 'package:lucidum_legalis/pages/main_page/omnibox/omnibox_list_tile_base.dart';
import 'package:lucidum_legalis/utils/constants.dart';
import 'package:lucidum_legalis/utils/utils.dart';
import 'package:lucidum_legalis/widgets/matched_text.dart';

class OmniboxListTileLawsuitFolder extends OmniboxListTileBase {
  final String folder;
  final Lawsuite lawsuit;
  final List<StringMatch> folderMatches;
  final List<StringMatch> lawsuitNameMatches;
  final void Function()? onOpenInExplorer;

  OmniboxListTileLawsuitFolder({
    super.key,
    required this.lawsuit,
    required this.folder,
    super.onPressed,
    this.onOpenInExplorer,
    this.folderMatches = const [],
    this.lawsuitNameMatches = const [],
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
            child: IconUtils.lawsuiteIcon(lawsuit.state),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 2),
            child: MatchedText(
              text: lawsuit.name,
              matches: lawsuitNameMatches,
            ),
          ),
        ],
      ),
    );
  }
}
