import 'package:flutter/material.dart';

abstract class OmniboxListTileBase extends StatelessWidget {
  final void Function()? onPressed;
  final selected = ValueNotifier<bool>(false);

  OmniboxListTileBase({super.key, this.onPressed});
}
