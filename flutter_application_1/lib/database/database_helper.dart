import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseHelper {
  static final DatabaseHelper instance =
      DatabaseHelper._internal();

  static Database? _database;

  DatabaseHelper._internal();

  Future<Database> get database async {
    if (_database != null) {
      return _database!;
    }

    _database = await _initializeDatabase();

    return _database!;
  }

  Future<Database> _initializeDatabase() async {
    final dbPath = await getDatabasesPath();

    final path = join(
      dbPath,
      'afp_finanzas.db',
    );

    return await openDatabase(
      path,
      version: 2,
      onConfigure: (db) async {
        await db.execute(
          'PRAGMA foreign_keys = ON',
        );
      },
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
    );
  }

  // CREAR TABLAS
  Future<void> _onCreate(
    Database db,
    int version,
  ) async {
    await db.execute('''
      CREATE TABLE usuarios (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        usuario TEXT NOT NULL UNIQUE,
        password_hash TEXT NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE tipos_ingreso (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nombre TEXT NOT NULL,
        color TEXT NOT NULL,
        usuario_id INTEGER NOT NULL,
        FOREIGN KEY(usuario_id)
          REFERENCES usuarios(id)
      )
    ''');

    await db.execute('''
      CREATE TABLE tipos_gasto (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nombre TEXT NOT NULL,
        color TEXT NOT NULL,
        usuario_id INTEGER NOT NULL,
        FOREIGN KEY(usuario_id)
          REFERENCES usuarios(id)
      )
    ''');

    await db.execute('''
      CREATE TABLE recurrencias (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        concepto TEXT NOT NULL,
        cantidad REAL NOT NULL,
        cantidad_intervalo INTEGER NOT NULL,
        unidad_intervalo TEXT NOT NULL,
        activo INTEGER NOT NULL DEFAULT 1,
        tipo_movimiento TEXT NOT NULL,
        tipo_id INTEGER NOT NULL,
        usuario_id INTEGER NOT NULL,
        FOREIGN KEY(usuario_id)
          REFERENCES usuarios(id)
      )
    ''');

    await db.execute('''
      CREATE TABLE ingresos (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        concepto TEXT NOT NULL,
        cantidad REAL NOT NULL,
        fecha TIMESTAMP NOT NULL,
        tipo_ingreso_id INTEGER NOT NULL,
        recurrencia_id INTEGER,
        usuario_id INTEGER NOT NULL,
        FOREIGN KEY(usuario_id)
          REFERENCES usuarios(id),
        FOREIGN KEY(tipo_ingreso_id)
          REFERENCES tipos_ingreso(id),
        FOREIGN KEY(recurrencia_id)
          REFERENCES recurrencias(id)
      )
    ''');

    await db.execute('''
      CREATE TABLE gastos (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        concepto TEXT NOT NULL,
        cantidad REAL NOT NULL,
        fecha TIMESTAMP NOT NULL,
        tipo_gasto_id INTEGER NOT NULL,
        recurrencia_id INTEGER,
        usuario_id INTEGER NOT NULL,
        FOREIGN KEY(usuario_id)
          REFERENCES usuarios(id),
        FOREIGN KEY(tipo_gasto_id)
          REFERENCES tipos_gasto(id),
        FOREIGN KEY(recurrencia_id)
          REFERENCES recurrencias(id)
      )
    ''');

    await db.execute('''
      CREATE TABLE ahorros (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        concepto TEXT NOT NULL,
        meta REAL NOT NULL,
        cantidad_actual REAL NOT NULL,
        apartado_automatico REAL DEFAULT 0,
        activo INTEGER NOT NULL DEFAULT 1,
        usuario_id INTEGER NOT NULL,
        FOREIGN KEY(usuario_id)
          REFERENCES usuarios(id)
      )
    ''');

    await db.execute('''
      CREATE TABLE ahorro_recurrente (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        ahorro_id INTEGER NOT NULL,
        cantidad REAL NOT NULL,
        cantidad_intervalo INTEGER NOT NULL,
        unidad_intervalo TEXT NOT NULL,
        fecha_siguiente TIMESTAMP NOT NULL,
        activo INTEGER NOT NULL DEFAULT 1,
        FOREIGN KEY(ahorro_id)
          REFERENCES ahorros(id)
      )
    ''');

    await db.execute('''
      CREATE TABLE presupuestos (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        concepto TEXT NOT NULL,
        cantidad REAL NOT NULL,
        activo INTEGER NOT NULL DEFAULT 1,
        fecha_inicio DATE NOT NULL,
        fecha_fin DATE NOT NULL,
        usuario_id INTEGER NOT NULL,
        FOREIGN KEY(usuario_id)
          REFERENCES usuarios(id)
      )
    ''');

    await db.execute('''
      CREATE TABLE configuracion (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        notificar_ingresos INTEGER NOT NULL DEFAULT 1,
        notificar_gastos INTEGER NOT NULL DEFAULT 1,
        notificar_ahorros INTEGER NOT NULL DEFAULT 1,
        notificar_presupuestos INTEGER NOT NULL DEFAULT 1,
        usuario_id INTEGER NOT NULL,
        FOREIGN KEY(usuario_id)
          REFERENCES usuarios(id)
      )
    ''');

    await _createNotificationsTable(db);
  }

  // ACTUALIZAR BASE DE DATOS
  Future<void> _onUpgrade(
    Database db,
    int oldVersion,
    int newVersion,
  ) async {
    if (oldVersion < 2) {
      await _createNotificationsTable(db);
    }
  }

  // CREAR TABLA DE NOTIFICACIONES
  Future<void> _createNotificationsTable(
    Database db,
  ) async {
    await db.execute('''
      CREATE TABLE notificaciones (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        titulo TEXT NOT NULL,
        mensaje TEXT NOT NULL,
        tipo TEXT NOT NULL,
        fecha TIMESTAMP NOT NULL,
        leida INTEGER NOT NULL DEFAULT 0,
        usuario_id INTEGER NOT NULL,
        FOREIGN KEY(usuario_id)
          REFERENCES usuarios(id)
      )
    ''');
  }

  // INSERT
  Future<int> insert(
    String table,
    Map<String, dynamic> values,
  ) async {
    final db = await database;

    return await db.insert(
      table,
      values,
    );
  }

  // REGISTRAR AHORRO Y APARTADO RECURRENTE
  Future<int> insertSavings({
    required String concepto,
    required double meta,
    required double apartadoAutomatico,
    required int cantidadIntervalo,
    required String unidadIntervalo,
    required int usuarioId,
  }) async {
    final db = await database;

    final fechaActual = DateTime.now();

    late DateTime fechaSiguiente;

    switch (unidadIntervalo) {
      case 'Días':
        fechaSiguiente = fechaActual.add(
          Duration(days: cantidadIntervalo),
        );
        break;

      case 'Semanas':
        fechaSiguiente = fechaActual.add(
          Duration(days: cantidadIntervalo * 7),
        );
        break;

      case 'Quincenas':
        fechaSiguiente = fechaActual.add(
          Duration(days: cantidadIntervalo * 15),
        );
        break;

      case 'Meses':
        fechaSiguiente = DateTime(
          fechaActual.year,
          fechaActual.month + cantidadIntervalo,
          fechaActual.day,
        );
        break;

      case 'Años':
        fechaSiguiente = DateTime(
          fechaActual.year + cantidadIntervalo,
          fechaActual.month,
          fechaActual.day,
        );
        break;

      default:
        throw Exception(
          'Unidad de tiempo no válida',
        );
    }

    return await db.transaction((txn) async {
      final ahorroId = await txn.insert(
        'ahorros',
        {
          'concepto': concepto,
          'meta': meta,
          'cantidad_actual': 0,
          'apartado_automatico': apartadoAutomatico,
          'activo': 1,
          'usuario_id': usuarioId,
        },
      );

      await txn.insert(
        'ahorro_recurrente',
        {
          'ahorro_id': ahorroId,
          'cantidad': apartadoAutomatico,
          'cantidad_intervalo': cantidadIntervalo,
          'unidad_intervalo': unidadIntervalo,
          'fecha_siguiente':
              fechaSiguiente.toIso8601String(),
          'activo': 1,
        },
      );

      return ahorroId;
    });
  }

  // SELECT
  Future<List<Map<String, dynamic>>> getAll(
    String table,
  ) async {
    final db = await database;

    return await db.query(table);
  }

  // SELECT POR ID
  Future<Map<String, dynamic>?> getById(
    String table,
    int id,
  ) async {
    final db = await database;

    final result = await db.query(
      table,
      where: 'id = ?',
      whereArgs: [id],
      limit: 1,
    );

    if (result.isEmpty) {
      return null;
    }

    return result.first;
  }

  // UPDATE
  Future<int> update(
    String table,
    int id,
    Map<String, dynamic> values,
  ) async {
    final db = await database;

    return await db.update(
      table,
      values,
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // DELETE
  Future<int> delete(
    String table,
    int id,
  ) async {
    final db = await database;

    return await db.delete(
      table,
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // CONSULTA LIBRE
  Future<List<Map<String, dynamic>>> rawQuery(
    String sql, [
    List<dynamic>? arguments,
  ]) async {
    final db = await database;

    return await db.rawQuery(
      sql,
      arguments,
    );
  }

  // INSERT LIBRE
  Future<int> rawInsert(
    String sql, [
    List<dynamic>? arguments,
  ]) async {
    final db = await database;

    return await db.rawInsert(
      sql,
      arguments,
    );
  }

  // UPDATE LIBRE
  Future<int> rawUpdate(
    String sql, [
    List<dynamic>? arguments,
  ]) async {
    final db = await database;

    return await db.rawUpdate(
      sql,
      arguments,
    );
  }

  // DELETE LIBRE
  Future<int> rawDelete(
    String sql, [
    List<dynamic>? arguments,
  ]) async {
    final db = await database;

    return await db.rawDelete(
      sql,
      arguments,
    );
  }

  // CERRAR BASE DE DATOS
  Future<void> close() async {
    final db = await database;

    await db.close();

    _database = null;
  }
}
