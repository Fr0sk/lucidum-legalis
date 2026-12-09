import 'package:flutter/widgets.dart';

class FolderRequest {
  final String path;

  FolderRequest(this.path);
}

class TabState<T> {
  final int id;
  final Stream<T> dataStream;
  final dataNotifier = ValueNotifier<T?>(null);
  final folder = ValueNotifier<FolderRequest?>(null);
  final ValueNotifier<bool> editNotifier;

  TabState({
    required this.dataStream,
    required this.id,
    bool edit = false,
    String? initialFolder,
  }) : editNotifier = ValueNotifier(edit) {
    if (initialFolder != null) {
      folder.value = FolderRequest(initialFolder);
    }

    dataStream.listen((event) {
      dataNotifier.value = event;
      //dataNotifier.notifyListeners();
    });
  }

  set edit(bool edit) {
    editNotifier.value = edit;
    //editNotifier.notifyListeners();
  }

  void toggleEdit() => edit = !editNotifier.value;

  bool get edit => editNotifier.value;

  /*@override
  bool operator ==(o) => o is TabState<T> && o.id == id;

  @override
  int get hashCode => '${T.runtimeType.toString()}$id'.hashCode;*/
}
