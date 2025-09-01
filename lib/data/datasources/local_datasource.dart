
import 'package:dependencies/path/path.dart';
import 'package:dependencies/sqflite/sqflite.dart';
import 'package:saleapp/data/models/invoice_model.dart';

class LocalDataSource {
  static final LocalDataSource instance = LocalDataSource._init();
  static Database? _database;

  LocalDataSource._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('invoices.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);
    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
    CREATE TABLE invoices (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      storeName TEXT NOT NULL,
      invoiceId TEXT NOT NULL,
      amount REAL NOT NULL,
      date TEXT NOT NULL
    )
    ''');
  }

  Future<void> insertInvoice(InvoiceModel invoice) async {
    final db = await database;
    await db.insert('invoices', invoice.toMap(), conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<List<InvoiceModel>> getInvoices() async {
    final db = await database;
    final maps = await db.query('invoices');
    return List.generate(maps.length, (i) => InvoiceModel.fromMap(maps[i]));
  }

  Future<List<String>> getStoreNames() async {
    final db = await database;
    final maps = await db.query('invoices', columns: ['storeName'], distinct: true);
    return List.generate(maps.length, (i) => maps[i]['storeName'] as String);
  }

  Future<void> updateInvoiceAmount(int id, double newAmount) async {
    final db = await database;
    await db.update(
      'invoices',
      {'amount': newAmount},
      where: 'id = ?',
      whereArgs: [id],
    );
  }
   Future<void> deleteInvoice(int id) async {
    final db = await database;
    await db.delete(
      'invoices',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}