import 'dart:io';

import 'package:drift/drift.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lucidum_legalis/database/tables/alerts.dart';
import 'package:lucidum_legalis/database/tables/clients.dart';
import 'package:lucidum_legalis/database/tables/clients_lawsuites.dart';
import 'package:lucidum_legalis/database/tables/lawsuite_notes.dart';
import 'package:lucidum_legalis/database/tables/lawsuites.dart';
import 'package:lucidum_legalis/database/user_database.dart';

void main() {
  late Directory tempDir;
  late UserDatabase db;

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp('lucidum_db_test');
    db = UserDatabase(databaseDir: tempDir);
  });

  tearDown(() async {
    await db.close();
    await tempDir.delete(recursive: true);
  });

  test('deleting a lawsuit removes dependents and frees its id', () async {
    await db.lawsuiteDao.insertLawsuite(LawsuitesCompanion.insert(
      id: const Value(1),
      name: 'One',
      state: LawsuiteState.open,
      createdAt: DateTime.now(),
    ));
    await db.lawsuiteDao.insertLawsuite(LawsuitesCompanion.insert(
      id: const Value(2),
      name: 'Two',
      state: LawsuiteState.open,
      createdAt: DateTime.now(),
    ));
    await db.clientDao.insertClient(ClientsCompanion.insert(
      id: const Value(1),
      name: 'Client',
      type: ClientType.person,
      createdAt: DateTime.now(),
    ));
    await db.clientLawsuiteDao.insertAssociation(
      ClientsLawsuitesCompanion.insert(
        clientId: 1,
        lawsuiteId: 1,
      ),
    );
    await db.into(db.lawsuiteNotes).insert(LawsuiteNotesCompanion.insert(
      lawsuiteId: 1,
      title: const Value('Note'),
      content: const Value('Content'),
    ));
    await db.alertDao.insertAlert(AlertsCompanion.insert(
      type: AlertType.lawsuite,
      emitAt: DateTime.now(),
      createdAt: DateTime.now(),
      metadata: const Value('1'),
    ));

    final lawsuit = await db.lawsuiteDao.getLawsuiteById(1);
    await db.lawsuiteDao.deleteLawsuite(lawsuit);

    expect(await db.lawsuiteDao.getAll(), hasLength(1));
    expect(await db.select(db.clientsLawsuites).get(), isEmpty);
    expect(await db.select(db.lawsuiteNotes).get(), isEmpty);
    expect(await db.select(db.alerts).get(), isEmpty);

    final reusedId = await db.lawsuiteDao.nextFreeId();
    expect(reusedId, 1);

    await db.lawsuiteDao.insertLawsuite(LawsuitesCompanion.insert(
      id: Value(reusedId),
      name: 'Reused',
      state: LawsuiteState.open,
      createdAt: DateTime.now(),
    ));

    expect((await db.lawsuiteDao.getLawsuiteById(1)).name, 'Reused');
  });
}
