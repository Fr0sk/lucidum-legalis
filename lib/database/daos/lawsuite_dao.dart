import 'package:drift/drift.dart';
import 'package:lucidum_legalis/database/tables/alerts.dart';
import 'package:lucidum_legalis/database/tables/clients_lawsuites.dart';
import 'package:lucidum_legalis/database/tables/lawsuite_againsts.dart';
import 'package:lucidum_legalis/database/tables/lawsuite_notes.dart';
import 'package:lucidum_legalis/database/tables/lawsuites.dart';
import 'package:lucidum_legalis/database/user_database.dart';

part 'lawsuite_dao.g.dart';

@DriftAccessor(tables: [
  Lawsuites,
  LawsuiteAgainsts,
  ClientsLawsuites,
  LawsuiteNotes,
  Alerts
])
class LawsuiteDao extends DatabaseAccessor<UserDatabase>
    with _$LawsuiteDaoMixin {
  LawsuiteDao(super.db);

  // Creates
  Future<int> insertLawsuite(Insertable<Lawsuite> lawsuite) =>
      into(lawsuites).insert(lawsuite);

  Future<int> insertAgainst(Insertable<LawsuiteAgainst> against) =>
      into(lawsuiteAgainsts).insert(against);

  // Reads
  Future<List<Lawsuite>> getAll() => select(lawsuites).get();

  /// Returns the lowest positive ID that is not used by a lawsuit.
  Future<int> nextFreeId() async {
    final usedIds = (await getAll()).map((lawsuite) => lawsuite.id).toSet();

    var nextId = 1;
    while (usedIds.contains(nextId)) {
      nextId++;
    }

    return nextId;
  }

  Stream<List<Lawsuite>> watchAllLawsuites() => select(lawsuites).watch();

  Stream<Lawsuite> watchLawsuiteById(int id) =>
      (select(lawsuites)..where((lawsuite) => lawsuite.id.equals(id)))
          .watchSingle();

  Future<Lawsuite> getLawsuiteById(int id) =>
      (select(lawsuites)..where((lawsuite) => lawsuite.id.equals(id)))
          .getSingle();

  Future<List<LawsuiteAgainst>> getAllAgainst(int lawsuiteId) =>
      (select(lawsuiteAgainsts)
            ..where((tbl) => tbl.lawsuiteId.equals(lawsuiteId)))
          .get();

  Stream<List<LawsuiteAgainst>> watchAllAgainst(int lawsuiteId) =>
      (select(lawsuiteAgainsts)
            ..where((tbl) => tbl.lawsuiteId.equals(lawsuiteId)))
          .watch();

  // Updates
  Future<bool> updateLawsuite(Insertable<Lawsuite> lawsuite) =>
      update(lawsuites).replace(lawsuite);

  Future<bool> updateAgainst(Insertable<LawsuiteAgainst> against) =>
      update(lawsuiteAgainsts).replace(against);

  // Deletes
  Future<int> deleteLawsuite(Lawsuite lawsuite) async {
    await (delete(clientsLawsuites)
          ..where((tbl) => tbl.lawsuiteId.equals(lawsuite.id)))
        .go();
    await (delete(lawsuiteNotes)
          ..where((tbl) => tbl.lawsuiteId.equals(lawsuite.id)))
        .go();
    await (delete(alerts)
          ..where((tbl) =>
              tbl.type.equalsValue(AlertType.lawsuite) &
              tbl.metadata.equals(lawsuite.id.toString())))
        .go();
    await (delete(lawsuiteAgainsts)
          ..where((tbl) => tbl.lawsuiteId.equals(lawsuite.id)))
        .go();
    return delete(lawsuites).delete(lawsuite);
  }

  Future<void> deleteLawsuiteById(int id) async {
    final lawsuite = await (select(lawsuites)
          ..where((lawsuite) => lawsuite.id.equals(id)))
        .getSingleOrNull();

    if (lawsuite != null) {
      await deleteLawsuite(lawsuite);
    }
  }

  Future<void> deleteAgainstById(int id) =>
      (delete(lawsuiteAgainsts)..where((against) => against.id.equals(id)))
          .go();
}
