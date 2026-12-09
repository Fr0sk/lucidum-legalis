// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lawsuite_dao.dart';

// ignore_for_file: type=lint
mixin _$LawsuiteDaoMixin on DatabaseAccessor<UserDatabase> {
  $LawsuitesTable get lawsuites => attachedDatabase.lawsuites;
  $LawsuiteAgainstsTable get lawsuiteAgainsts =>
      attachedDatabase.lawsuiteAgainsts;
  LawsuiteDaoManager get managers => LawsuiteDaoManager(this);
}

class LawsuiteDaoManager {
  final _$LawsuiteDaoMixin _db;
  LawsuiteDaoManager(this._db);
  $$LawsuitesTableTableManager get lawsuites =>
      $$LawsuitesTableTableManager(_db.attachedDatabase, _db.lawsuites);
  $$LawsuiteAgainstsTableTableManager get lawsuiteAgainsts =>
      $$LawsuiteAgainstsTableTableManager(
          _db.attachedDatabase, _db.lawsuiteAgainsts);
}
