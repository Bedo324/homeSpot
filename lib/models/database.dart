import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/property.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('bookmarks.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE bookmarks (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT,
        address TEXT,
        imageUrl TEXT,
        distance TEXT,
        price TEXT,
        bedrooms INTEGER,
        bathrooms INTEGER
      )
    ''');
  }

  Future<int> addBookmark(Property property) async {
    final db = await instance.database;
    return await db.insert('bookmarks', {
      'title': property.title,
      'address': property.address,
      'imageUrl': property.imageUrl,
      'distance': property.distance,
      'price': property.price,
      'bedrooms': property.bedrooms,
      'bathrooms': property.bathrooms,
    });
  }

  Future<List<Property>> getBookmarks() async {
    final db = await instance.database;
    final result = await db.query('bookmarks');

    return result.map((row) {
      return Property(
        id: 'bookmark_${row['id']}',
        title: row['title'] as String,
        address: row['address'] as String,
        imageUrl: row['imageUrl'] as String,
        distance: row['distance'] as String,
        price: row['price'] as String,
        bedrooms: row['bedrooms'] as int,
        bathrooms: row['bathrooms'] as int,
        description: '',
        ownerName: '',
        ownerImage: '',
        galleryImages: [],
        mapImage: '',
      );
    }).toList();
  }

  Future<int> removeBookmark(String title) async {
    final db = await instance.database;
    return await db.delete('bookmarks', where: 'title = ?', whereArgs: [title]);
  }

  Future<bool> isBookmarked(String title) async {
    final db = await instance.database;
    final result =
        await db.query('bookmarks', where: 'title = ?', whereArgs: [title]);
    return result.isNotEmpty;
  }

  Future close() async {
    final db = await instance.database;
    db.close();
  }
}
