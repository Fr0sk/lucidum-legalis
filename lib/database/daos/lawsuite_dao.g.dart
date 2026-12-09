// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lawsuite_dao.dart';

// ignore_for_file: type=lint
mixin _$LawsuiteDaoMixin on DatabaseAccessor<UserDatabase> {
  $LawsuitesTable get lawsuites => attachedDatabase.lawsuites;
  $LawsuiteAgainstsTable get lawsuiteAgainsts =>
      attachedDatabase.lawsuiteAgainsts;
  $ClientsLawsuitesTable get clientsLawsuites =>
      attachedDatabase.clientsLawsuites;
  $LawsuiteNotesTable get lawsuiteNotes => attachedDatabase.lawsuiteNotes;
  $AlertsTable get alerts => attachedDatabase.alerts;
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
  $$ClientsLawsuitesTableTableManager get clientsLawsuites =>
      $$ClientsLawsuitesTableTableManager(
          _db.attachedDatabase, _db.clientsLawsuites);
  $$LawsuiteNotesTableTableManager get lawsuiteNotes =>
      $$LawsuiteNotesTableTableManager(_db.attachedDatabase, _db.lawsuiteNotes);
  $$AlertsTableTableManager get alerts =>
      $$AlertsTableTableManager(_db.attachedDatabase, _db.alerts);
}
