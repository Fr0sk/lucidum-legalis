// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'client_lawsuite_dao.dart';

// ignore_for_file: type=lint
mixin _$ClientLawsuiteDaoMixin on DatabaseAccessor<UserDatabase> {
  $ClientsLawsuitesTable get clientsLawsuites =>
      attachedDatabase.clientsLawsuites;
  $LawsuitesTable get lawsuites => attachedDatabase.lawsuites;
  $ClientsTable get clients => attachedDatabase.clients;
  ClientLawsuiteDaoManager get managers => ClientLawsuiteDaoManager(this);
}

class ClientLawsuiteDaoManager {
  final _$ClientLawsuiteDaoMixin _db;
  ClientLawsuiteDaoManager(this._db);
  $$ClientsLawsuitesTableTableManager get clientsLawsuites =>
      $$ClientsLawsuitesTableTableManager(
          _db.attachedDatabase, _db.clientsLawsuites);
  $$LawsuitesTableTableManager get lawsuites =>
      $$LawsuitesTableTableManager(_db.attachedDatabase, _db.lawsuites);
  $$ClientsTableTableManager get clients =>
      $$ClientsTableTableManager(_db.attachedDatabase, _db.clients);
}
