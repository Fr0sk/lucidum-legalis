import 'package:flutter/material.dart';
import 'package:lucidum_legalis/utils/constants.dart';
import 'package:lucidum_legalis/widgets/titled_card.dart';

class InformationHeader extends StatelessWidget {
  //final TextEditingController nameController;
  final bool editMode;
  final Widget icon;
  final Widget? child;
  final String? title;
  final Widget? titleWidget;
  final Widget? onRight;
  final void Function()? onEdit;
  final void Function()? onSave;
  final void Function()? onDelete;

  const InformationHeader({
    super.key,
    //required this.nameController,
    required this.editMode,
    required this.icon,
    this.child,
    this.onEdit,
    this.onSave,
    this.onDelete,
    this.title,
    this.titleWidget,
    this.onRight,
  });

  @override
  Widget build(BuildContext context) {
    final titleStyle = Theme.of(context).textTheme.titleLarge?.copyWith(
          color: Colors.grey,
          fontStyle: FontStyle.italic,
        );

    return TitledCard(
      title: Row(
        children: [
          Expanded(
            child: DefaultTextStyle(
              style: titleStyle ?? const TextStyle(),
              maxLines: 1,
              softWrap: false,
              overflow: TextOverflow.fade,
              child: titleWidget ?? Text(title ?? ''),
            ),
          ),
          if (onRight != null) onRight!,
          if (editMode)
            IconButton(
              onPressed: onSave,
              icon: AppIcons.save,
              color: Colors.green,
            ),
          if (editMode)
            IconButton(
              onPressed: onDelete,
              icon: AppIcons.delete,
              color: Colors.red[700],
            ),
          IconButton(
            onPressed: onEdit,
            icon: AppIcons.edit,
            color: editMode ? Theme.of(context).colorScheme.secondary : null,
          ),
        ],
      ),
      child: child,
    );
  }
}
