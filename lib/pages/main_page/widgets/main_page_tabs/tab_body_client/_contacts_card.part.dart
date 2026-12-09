part of 'tab_body_client.dart';

class _ContactsCard extends StatelessWidget {
  final int clientId;
  final bool editMode;
  final List<DynamicTextFieldController<ContactType>> contactsControllers;

  const _ContactsCard({
    required this.clientId,
    required this.editMode,
    required this.contactsControllers,
  });

  @override
  Widget build(BuildContext context) {
    return TitledCard(
      title: Row(
        children: [
          Text('Contacts'.tr(context: context), style: Theme.of(context).textTheme.titleLarge),
          const Spacer(),
          if (editMode)
            PopupMenuButton<ContactType>(
              onSelected: (type) {
                userDatabase.clientDao.insertContact(
                  ContactsCompanion.insert(
                    clientId: clientId,
                    contactType: type,
                  ),
                );
              },
              itemBuilder: (context) => [
                PopupMenuItem(
                  value: ContactType.phone,
                  child: Text('Phone'.tr(context: context)),
                ),
                PopupMenuItem(
                  value: ContactType.mobile,
                  child: Text('Mobile'.tr(context: context)),
                ),
                PopupMenuItem(
                  value: ContactType.email,
                  child: Text('Email'.tr(context: context)),
                ),
              ],
              child: Text(
                'Add contact'.tr(context: context),
                style: TextStyle(color: Theme.of(context).primaryColor),
              ),
            ),
        ],
      ),
      child: StreamBuilder<List<Contact>>(
        stream: userDatabase.clientDao.watchAllContacts(clientId),
        builder: (_, snapshot) {
          // Populate controllers list
          for (var contact in snapshot.data ?? <Contact>[]) {
            if (contact.clientId != clientId) {
              continue;
            }

            if (contactsControllers.indexWhere((c) => c.id == contact.id) ==
                -1) {
              contactsControllers.add(
                DynamicTextFieldController<ContactType>(
                    id: contact.id,
                    text: contact.contact,
                    custom: contact.contactType),
              );
            }
          }

          // Create children
          final children = <Widget>[];
          for (var controller in contactsControllers) {
            String label;
            switch (controller.custom) {
              case ContactType.phone:
                label = 'Phone'.tr(context: context);
                break;
              case ContactType.mobile:
                label = 'Mobile'.tr(context: context);
                break;
              case ContactType.email:
                label = 'Email'.tr(context: context);
                break;
              default:
                label = '';
            }

            children.add(
              DynamicTextField(
                controller: controller,
                readOnly: !editMode,
                label: label,
                deleteTooltip: 'Remove this field'.tr(context: context),
                onDelete: () async {
                  await userDatabase.clientDao.deleteContactById(controller.id);
                  contactsControllers.removeWhere((c) => c.id == controller.id);
                },
              ),
            );
          }

          if (children.isEmpty) {
            children.add(
              Text(
                'No contacts'.tr(context: context),
                style: Theme.of(context)
                    .textTheme
                    .bodySmall
                    ?.copyWith(fontStyle: FontStyle.italic),
              ),
            );
          }

          return CustomGrid(columns: 2, children: children);
        },
      ),
    );
  }
}
