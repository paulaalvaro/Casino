import 'package:flutter/material.dart';
import "package:sqflite/sqflite.dart";
import 'package:path/path.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  static Database? _database;

  factory DatabaseHelper() {
    return _instance;
  }

  DatabaseHelper._internal();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'my_database.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
    );
  }

Future<void> _onCreate(Database db, int version) async {
  await db.execute('''
CREATE TABLE usuario(
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  nombre TEXT NOT NULL UNIQUE,
  email TEXT NOT NULL UNIQUE,
  contraseña TEXT NOT NULL,
  fecha_nacimiento TEXT NOT NULL
)
  ''');

    await db.execute('''
      CREATE TABLE casinos(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        id_usuario INTEGER,
        nombre TEXT NOT NULL,
        FOREIGN KEY (id_usuario) REFERENCES usuario (id)
      )
    ''');

    await db.execute('''
      CREATE TABLE ruletas(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        id_casino INTEGER,
        nombre TEXT NOT NULL,
        lista_numeros TEXT,  -- Almacenamos la lista de números como una cadena de texto JSON
        FOREIGN KEY (id_casino) REFERENCES casinos (id)
      )
    ''');

    // Insertar el usuario Admin por defecto
    await db.insert('usuario', {
      'nombre': 'Admin',
      'contraseña': '1234',
      'email':'rraaii24@gmail.com',
      'fecha_nacimiento': '05-09-1997'
    });
  }

  // Métodos para manejar usuarios
  Future<int> insertUsuario(Map<String, dynamic> usuario) async {
    Database db = await database;
    return await db.insert('usuario', usuario);
  }

  Future<List<Map<String, dynamic>>> getUsuarios() async {
    Database db = await database;
    return await db.query('usuario');
  }

  Future<bool> comprobarCredenciales(String nombre, String contrasena) async {
    Database db = await database;
    List<Map<String, dynamic>> result = await db.query(
      'usuario',
      where: 'nombre = ? AND contraseña = ?',
      whereArgs: [nombre, contrasena],
    );
    return result.isNotEmpty;
  }

  // Métodos para manejar casinos
  Future<int> insertCasino(Map<String, dynamic> casino) async {
    Database db = await database;
    return await db.insert('casinos', casino);
  }

  Future<List<Map<String, dynamic>>> getCasinos() async {
    Database db = await database;
    return await db.query('casinos');
  }

  // Métodos para manejar ruletas
  Future<int> insertRuleta(Map<String, dynamic> ruleta) async {
    Database db = await database;
    return await db.insert('ruletas', ruleta);
  }

  Future<List<Map<String, dynamic>>> getRuletas() async {
    Database db = await database;
    return await db.query('ruletas');
  }

  Future<int> getIdUsuario(String nombreUsuario) async {
  Database db = await database;
  List<Map<String, dynamic>> result = await db.query(
    'usuario',
    columns: ['id'],
    where: 'nombre = ?',
    whereArgs: [nombreUsuario],
  );
  if (result.isNotEmpty) {
    return result.first['id'] as int;
  } else {
    return -1; // Retornar un valor predeterminado en caso de que no se encuentre el usuario
  }
}

Future<bool> checkIfUsernameExists(String username) async {
  final db = await database;
  final List<Map<String, dynamic>> result = await db.query(
    'usuario',
    where: 'nombre = ?',
    whereArgs: [username],
  );
  return result.isNotEmpty;
}

Future<bool> checkIfEmailExists(String email) async {
  final db = await database;
  final List<Map<String, dynamic>> result = await db.query(
    'usuario',
    where: 'email = ?',
    whereArgs: [email],
  );
  return result.isNotEmpty;
}
Future<bool> checkIfCasinoExists(String nombre, int idUsuario) async {
  Database db = await database;
  final List<Map<String, dynamic>> result = await db.query(
    'casinos',
    where: 'nombre = ? AND id_usuario = ?',
    whereArgs: [nombre, idUsuario],
  );
  return result.isNotEmpty;
}
Future<List<Map<String, dynamic>>> getCasinosByUserId(int idUsuario) async {
  Database db = await database;
  return await db.query(
    'casinos',
    where: 'id_usuario = ?',
    whereArgs: [idUsuario],
  );
}
Future<bool> checkIfRuletaExists(String nombre, int idCasino) async {
  final db = await database;
  final List<Map<String, dynamic>> result = await db.query(
    'ruletas',
    where: 'nombre = ? AND id_casino = ?',
    whereArgs: [nombre, idCasino],
  );
  return result.isNotEmpty;
}
Future<List<Map<String, dynamic>>> getRuletasByCasinoId(int casinoId) async {
  final db = await database;
  return await db.query(
    'ruletas',
    where: 'id_casino = ?',
    whereArgs: [casinoId],
  );
}
}