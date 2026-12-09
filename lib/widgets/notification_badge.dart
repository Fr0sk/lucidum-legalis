import 'package:flutter/material.dart';

class NotificationBadge extends StatelessWidget {
  final Widget icon;
  final int? count;
  final int maxCount;
  final bool showBadge;
  const NotificationBadge({
    super.key,
    required this.icon,
    this.count,
    this.maxCount = 99,
    this.showBadge = false,
  });

  @override
  Widget build(BuildContext context) {
    final show = showBadge || (count != null && count! > 0);

    if (count == null) {
      return Badge(
        isLabelVisible: show,
        child: icon,
      );
    }

    return Badge(
      alignment: AlignmentDirectional.topEnd,
      offset: const Offset(6, -6),
      padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 5),
      isLabelVisible: show,
      label: Text(
        count! > maxCount ? '$maxCount+' : count.toString(),
        style: const TextStyle(color: Colors.white, fontSize: 12),
      ),
      child: icon,
    );
  }
}
