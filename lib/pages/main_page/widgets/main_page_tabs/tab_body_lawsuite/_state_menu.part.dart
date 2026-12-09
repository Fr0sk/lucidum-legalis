part of 'tab_body_lawsuite.dart';

class _StateMenu extends StatelessWidget {
  final LawsuiteState state;
  final void Function(LawsuiteState newState)? onChanged;

  const _StateMenu({
    required this.state,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final focusNode = FocusNode();

    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: IconUtils.lawsuiteIcon(state),
        ),
        Stack(
          alignment: AlignmentDirectional.centerStart,
          //crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(0, 0, 0, 15),
              child: Text('State'.tr(context: context),
                  style: Theme.of(context).textTheme.bodySmall),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(0, 20, 0, 0),
              child: DropdownButton<LawsuiteState>(
                value: state,
                focusNode: focusNode,
                onChanged: (newState) {
                  focusNode.unfocus();
                  if (newState != null) {
                    onChanged?.call(newState);
                  }
                },
                items: [
                  DropdownMenuItem(
                    value: LawsuiteState.open,
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(0, 8, 8, 8),
                      child: Text(
                        'Opened'.tr(context: context),
                      ),
                    ),
                  ),
                  DropdownMenuItem(
                    value: LawsuiteState.closed,
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(0, 8, 8, 8),
                      child: Text(
                        'Closed'.tr(context: context),
                      ),
                    ),
                  ),
                  DropdownMenuItem(
                    value: LawsuiteState.waiting,
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(0, 8, 8, 8),
                      child: Text(
                        'Waiting'.tr(context: context),
                      ),
                    ),
                  ),
                  DropdownMenuItem(
                    value: LawsuiteState.requiresAttention,
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(0, 8, 8, 8),
                      child: Text(
                        'Requires Attention'.tr(context: context),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}
