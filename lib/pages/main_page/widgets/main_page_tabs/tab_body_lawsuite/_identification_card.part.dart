part of 'tab_body_lawsuite.dart';

class _IdentificationCard extends StatelessWidget {
  final int lawsuiteId;
  final bool editMode;
  final List<_AgainstController> againstControllers;

  const _IdentificationCard({
    required this.lawsuiteId,
    required this.againstControllers,
    this.editMode = false,
  });

  @override
  Widget build(BuildContext context) {
    return TitledCard(
      title: Row(
        children: [
          Text('Against Identification'.tr(context: context),
              style: Theme.of(context).textTheme.titleLarge),
          const Spacer(),
          if (editMode)
            TextButton(
              onPressed: () {
                userDatabase.lawsuiteDao.insertAgainst(
                  LawsuiteAgainstsCompanion.insert(
                    lawsuiteId: lawsuiteId,
                  ),
                );
              },
              child: Text('Add against field'.tr(context: context)),
            ),
        ],
      ),
      child: StreamBuilder<List<LawsuiteAgainst>>(
          stream: userDatabase.lawsuiteDao.watchAllAgainst(lawsuiteId),
          builder: (_, snapshot) {
            // Populate controllers list
            for (var against in snapshot.data ?? <LawsuiteAgainst>[]) {
              if (against.lawsuiteId != lawsuiteId) {
                continue;
              }
              if (againstControllers.indexWhere((c) => c.id == against.id) ==
                  -1) {
                againstControllers.add(
                  _AgainstController(
                      id: against.id,
                      againstText: against.against,
                      vatText: against.vat,
                      addressText: against.address),
                );
              }
            }

            // Create children
            final children = <Widget>[];
            for (var controller in againstControllers) {
              children.add(Row(
                children: [
                  FlexibleTextField(
                    controller: controller.against,
                    readOnly: !editMode,
                    labelText: 'Against'.tr(context: context),
                    flex: 2,
                  ),
                  FlexibleTextField(
                    controller: controller.address,
                    readOnly: !editMode,
                    labelText: 'Address'.tr(context: context),
                    flex: 2,
                  ),
                  DynamicTextField(
                    controller: controller.vat,
                    readOnly: !editMode,
                    label: 'Tax Number'.tr(context: context),
                    deleteTooltip: 'Remove this field'.tr(context: context),
                    onDelete: () async {
                      await userDatabase.lawsuiteDao
                          .deleteAgainstById(controller.id);
                      againstControllers
                          .removeWhere((c) => c.id == controller.id);
                    },
                  ),
                ],
              ));
            }

            if (children.isEmpty) {
              children.add(
                Text(
                  'No opposing party'.tr(context: context),
                  style: Theme.of(context)
                      .textTheme
                      .bodySmall
                      ?.copyWith(fontStyle: FontStyle.italic),
                ),
              );
            }
            return Column(children: children);
            //return CustomGrid(columns: 2, children: children);
          }),
    );
  }
}
