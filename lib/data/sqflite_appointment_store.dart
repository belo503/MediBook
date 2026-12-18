import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../contract/services.dart';
import '../models/appointment.dart';
import '../variant.dart';

class SqfliteAppointmentStore implements AppointmentStore {
  SqfliteAppointmentStore({DatabaseFactory? factory, String? path})
      : _factory = factory,
        _customPath = path;

  final DatabaseFactory? _factory;
  final String? _customPath;
  Database? _db;

  Future<Database> get _database async {
    if (_db != null) return _db!;
    _db = await _initDb();
    return _db!;
  }

  Future<Database> _initDb() async {
    final dbFactory = _factory ?? databaseFactory;
    final path = _customPath ?? join(await dbFactory.getDatabasesPath(), 'medibook.db');
    return await dbFactory.openDatabase(
      path,
      options: OpenDatabaseOptions(
        version: 1,
        onCreate: (db, version) async {
          await db.execute('''
            CREATE TABLE appointments (
              id INTEGER PRIMARY KEY AUTOINCREMENT,
              doctorId INTEGER NOT NULL,
              doctorName TEXT NOT NULL,
              patientName TEXT NOT NULL,
              phone TEXT NOT NULL,
              date TEXT NOT NULL,
              time TEXT NOT NULL,
              userEmail TEXT NOT NULL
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
    final orderBy = sortNewestFirst
        ? 'date DESC, time DESC'
        : 'date ASC, time ASC';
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
    final db = _db;
    if (db != null) {
      await db.close();
      _db = null;
    }
  }
}
