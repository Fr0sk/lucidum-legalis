part of 'tab_body_lawsuite.dart';

class _LawsuiteInformationTab extends StatelessWidget {
  final TabState<Lawsuite> tabState;

  final _nameController = TextEditingController();
  final _processNumberController = TextEditingController();
  final _districtController = TextEditingController();
  final _courtController = TextEditingController();
  final _judgementController = TextEditingController();
  final _formController = TextEditingController();
  final _legalSupportController = TextEditingController();
  final _againstControllers = <_AgainstController>[];
  final _nameTextFieldFocusNode = FocusNode();

  _LawsuiteInformationTab({required this.tabState});

  Future<void> _onSave() async {
    final lawsuite = tabState.dataNotifier.value;

    if (lawsuite != null) {
      await api.saveLawsuite(lawsuite.copyWith(
        name: _nameController.text,
        processNumber: drift.Value(_processNumberController.text),
        district: drift.Value(_districtController.text),
        court: drift.Value(_courtController.text),
        judgement: drift.Value(_judgementController.text),
        form: drift.Value(_formController.text),
        legalSupportNumber: drift.Value(_legalSupportController.text),
      ));

      for (var controller in _againstControllers) {
        await userDatabase.lawsuiteDao.updateAgainst(
          LawsuiteAgainstsCompanion(
            id: drift.Value(controller.id),
            against: drift.Value(controller.against.text),
            vat: drift.Value(controller.vat.text),
            address: drift.Value(controller.address.text),
            lawsuiteId: drift.Value(lawsuite.id),
          ),
        );
      }

      tabState.edit = false;
    }
  }

  Future<void> _onDelete(BuildContext context) async {
    final lawsuite = tabState.dataNotifier.value;
    if (lawsuite != null) {
      final result = await YesNoDialog.show(
          context: context,
          title: 'Delete {}?'.tr(context: context, args: [lawsuite.name]),
          description:
              'This action will also delete all the files associated with this lawsuite.'
                  .tr(context: context));
      if (result) {
        api.closeTab(tabState: tabState);
        await api.deleteLawsuite(lawsuite);
      }
    }
  }

  Future<void> onStateChanged(LawsuiteState newState) async {
    final lawsuite = tabState.dataNotifier.value;
    if (lawsuite != null && lawsuite.state != newState) {
      await api.saveLawsuite(lawsuite.copyWith(state: newState));
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = tabState;

    return ValueListenableBuilder<Lawsuite?>(
      valueListenable: state.dataNotifier,
      builder: (_, lawsuite, __) {
        if (lawsuite == null) {
          // lawsuite is loading
          return Container();
        }

        return ValueListenableBuilder<bool>(
          valueListenable: state.editNotifier,
          builder: (_, editMode, __) {
            _nameController.text = lawsuite.name;
            if (!editMode) {
              // If loading data
              _processNumberController.text = lawsuite.processNumber ?? '';
              _districtController.text = lawsuite.district ?? '';
              _courtController.text = lawsuite.court ?? '';
              _judgementController.text = lawsuite.judgement ?? '';
              _formController.text = lawsuite.form ?? '';
              _legalSupportController.text = lawsuite.legalSupportNumber ?? '';
              _againstControllers.clear();
            } else {
              // On edit select name text
              _nameController.selection = TextSelection(
                  baseOffset: 0, extentOffset: _nameController.text.length);
              _nameTextFieldFocusNode.requestFocus();
            }

            return SingleChildScrollView(
              controller: ScrollController(),
              child: Column(
                children: [
                  InformationHeader(
                    titleWidget: StreamBuilder<List<Client>>(
                      stream: api.database.clientLawsuiteDao
                          .watchClientsByLawsuiteId(lawsuite.id),
                      builder: (context, snapshot) {
                        final title = 'Lawsuite: {}'
                            .tr(context: context, args: ['${lawsuite.id}']);
                        final names = (snapshot.data ?? const <Client>[])
                            .map((client) => client.name)
                            .join(', ');

                        if (names.isEmpty) {
                          return Text(title);
                        }

                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(title),
                            const SizedBox(height: 2),
                            Row(
                              children: [
                                const IconTheme(
                                  data: IconThemeData(
                                    size: 16,
                                    color: Colors.grey,
                                  ),
                                  child: AppIcons.client,
                                ),
                                const SizedBox(width: 4),
                                Expanded(
                                  child: Text(
                                    names,
                                    maxLines: 1,
                                    softWrap: false,
                                    overflow: TextOverflow.fade,
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(color: Colors.grey),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        );
                      },
                    ),
                    editMode: state.edit,
                    icon: IconUtils.lawsuiteIcon(lawsuite.state),
                    onEdit: state.toggleEdit,
                    onSave: _onSave,
                    onDelete: () => _onDelete(context),
                    onRight: Tooltip(
                      message: 'Add reminder'.tr(context: context),
                      child: IconButton(
                          onPressed: () async {
                            final reminderId =
                                await api.createLawsuiteReminder(lawsuite.id);
                            await api.openReminder(reminderId);
                          },
                          icon: AppIcons.reminderAdd),
                    ),
                    child: Row(
                      children: [
                        FlexibleTextField(
                          controller: _nameController,
                          readOnly: !state.edit,
                          decoration: InputDecoration(labelText: 'Name'.tr(context: context)),
                          focusNode: _nameTextFieldFocusNode,
                        ),
                        _StateMenu(
                          state: lawsuite.state,
                          onChanged: onStateChanged,
                        ),
                      ],
                    ),
                  ),
                  _IdentificationCard(
                    lawsuiteId: lawsuite.id,
                    againstControllers: _againstControllers,
                    editMode: state.edit,
                  ),
                  TitledCard(
                    titleText: 'Judgement'.tr(context: context),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            FlexibleTextField(
                              controller: _processNumberController,
                              readOnly: !state.edit,
                              labelText: 'Process Number'.tr(context: context),
                            ),
                            FlexibleTextField(
                              controller: _legalSupportController,
                              readOnly: !state.edit,
                              labelText: 'Legal Support Number'.tr(context: context),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            FlexibleTextField(
                              controller: _districtController,
                              readOnly: !state.edit,
                              labelText: 'District'.tr(context: context),
                            ),
                            FlexibleTextField(
                              controller: _courtController,
                              readOnly: !state.edit,
                              labelText: 'Court'.tr(context: context),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            FlexibleTextField(
                              controller: _judgementController,
                              readOnly: !state.edit,
                              labelText: 'Judge/Section'.tr(context: context),
                            ),
                            FlexibleTextField(
                              controller: _formController,
                              readOnly: !state.edit,
                              labelText: 'Form'.tr(context: context),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          'Created at {}'.tr(context: context, 
                            args: [
                              DateFormat('dd-MM-yyyy')
                                  .format(lawsuite.createdAt),
                            ],
                          ),
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall
                              ?.copyWith(fontStyle: FontStyle.italic),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
