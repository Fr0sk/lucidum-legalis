import 'package:desktop_drop/desktop_drop.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_mdi_icons/flutter_mdi_icons.dart';

class AnimatedDropTarget extends StatefulWidget {
  final Widget child;
  final void Function(DropDoneDetails)? onDragDone;

  const AnimatedDropTarget({
    super.key,
    required this.child,
    this.onDragDone,
  });

  @override
  State<AnimatedDropTarget> createState() => _AnimatedDropTargetState();
}

class _AnimatedDropTargetState extends State<AnimatedDropTarget> {
  bool _dragging = false;

  @override
  Widget build(BuildContext context) {
    return DropTarget(
      onDragDone: widget.onDragDone,
      onDragEntered: (detail) {
        setState(() {
          _dragging = true;
        });
      },
      onDragExited: (detail) {
        setState(() {
          _dragging = false;
        });
      },
      child: Container(
        color: _dragging ? Colors.lightBlue.withValues(alpha: 0.4) : null,
        child: Stack(
          children: [
            widget.child,
            if (_dragging)
              Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Mdi.cloudUpload),
                    Text('Drop Files Here'.tr(context: context),
                        style: Theme.of(context).textTheme.titleLarge),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
