
import 'package:sqflite/sqflite.dart';
import '../contract/services.dart';
import '../models/appointment.dart';
import '../variant.dart';

class SqfliteAppointmentStore implements AppointmentStore {
  SqfliteAppointmentStore({DatabaseFactory? factory, String? path})
      : _factory = factory,
        _path = path;

  final DatabaseFactory? _factory;
  final String? _path;
  Database? _db;

  Future<Database> get _database async {
    if (_db != null) return _db!;
    _db = await _initDb();
    return _db!;
  }

  Future<Database> _initDb() async {
    final f = _factory ?? databaseFactory;
    final p = _path ?? '${await getDatabasesPath()}/medibook.db';
    return await f.openDatabase(
      p,
      options: OpenDatabaseOptions(
        version: 1,
        onCreate: (db, version) async {
          await db.execute('''
            CREATE TABLE appointments (
              id INTEGER PRIMARY KEY AUTOINCREMENT,
              doctorId INTEGER,
              doctorName TEXT,
              patientName TEXT,
              phone TEXT,
              date TEXT,
              time TEXT,
              userEmail TEXT
            )
          ''');
        },
      ),
    );
  }

  @override
  Future<int> insert(Appointment appointment) async {
    final db = await _database;
    return await db.insert('appointments', appointment.toMap());
  }

  @override
  Future<List<Appointment>> getAll() async {
    final db = await _database;
    final orderBy = sortNewestFirst ? 'date DESC, time DESC' : 'date ASC, time ASC';
    final maps = await db.query('appointments', orderBy: orderBy);
    return maps.map((m) => Appointment.fromMap(m)).toList();
  }

  @override
  Future<void> delete(int id) async {
    final db = await _database;
    await db.delete('appointments', where: 'id = ?', whereArgs: [id]);
  }

  @override
  Future<void> close() async {
    if (_db != null) {
      await _db!.close();
      _db = null;
    }
  }
}
