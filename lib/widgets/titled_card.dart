import 'package:flutter/material.dart';

class TitledCard extends StatelessWidget {
  final String titleText;
  final Widget? title;
  final Widget? child;

  const TitledCard({super.key, this.titleText = '', this.title, this.child});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            title ??
                Text(titleText, style: Theme.of(context).textTheme.titleLarge),
            if (child != null) child!
          ],
        ),
      ),
    );
  }
}
