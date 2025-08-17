import 'package:firebeeprojectseven/model/contactModel.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart' as path;

class DB_HELPER{

  final String _creatingTable = '''
  CREATE TABLE $tableName(
  $tableColId INTEGER PRIMARY KEY AUTOINCREMENT,
  $tableColName TEXT,
  $tableColProfession TEXT,
  $tableColPhone TEXT,
  $tableColEmail TEXT,
  $tableColAddress TEXT,
  $tableColWebsite TEXT,
  $tableColImage TEXT,
  $tableColFavorite INTEGER
  )
  
  ''';

  Future<Database> _open() async
  {
    final root = await getDatabasesPath();
    final dbPath = path.join(root,"databaseONE.db");

    return openDatabase(dbPath,version: 2,onCreate: (db,version){
      db.execute(_creatingTable);
    },

    );

  }

  // insert method
 Future<int> insertContact(ContactModel model) async
 {
   final db = await _open();
   return db.insert(tableName, model.toMap());
 }

 //reading the inserted data

Future<List<ContactModel>> getAllModels() async{
    final db =await _open();
    final ListOfMap =await db.query(tableName);
    return List.generate(ListOfMap.length, (index) =>ContactModel.fromTable(ListOfMap[index]),);
}

//delete method

Future<int> deleteContact(int id) async {
    final db =await _open();
    return db.delete(tableName,where: "$tableColId = ? ",whereArgs: [id]);
}

//update method

Future<int> updatefavorite(int id,int value)
async {

  final db = await _open();
  return db.update(tableName, {tableColFavorite : value},where: '$tableColId =?',whereArgs: [id]);

}
//fetching the favorite cantact
//copy and paste the getAllModel method , and make some changes

  Future<List<ContactModel>> getAllFavoriteModels() async{
    final db =await _open();
    final ListOfMap =await db.query(tableName,where: '$tableColFavorite = ?',whereArgs: [1]);
    return List.generate(ListOfMap.length, (index) =>ContactModel.fromTable(ListOfMap[index]),);
  }

  //last method
  Future<ContactModel> getAllModelsById( int id) async{
    final db =await _open();
    final ListOfMap =await db.query(tableName,where: "$tableColId =?",whereArgs: [id]);
    return ContactModel.fromTable(ListOfMap.first);
  }

}