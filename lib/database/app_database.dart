import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

part 'app_database.g.dart';

@DriftDatabase(include: {'tables.drift'})
class AppDatabase extends _$AppDatabase {
  // Singleton simple: una sola instancia en toda la app
  static AppDatabase? _instance;
  static AppDatabase get instance => _instance ??= AppDatabase._internal();

  AppDatabase._internal() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll(); // crea todas las tablas definidas en tables.drift
    },
    onUpgrade: (m, from, to) async {
      // cuando quieras cambiar el esquema en el futuro, aquí haces migraciones
    },
  );
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'nutri_app.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}
