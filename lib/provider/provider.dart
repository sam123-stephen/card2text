import 'package:firebeeprojectseven/database/database.dart';
import 'package:firebeeprojectseven/model/contactModel.dart';
import 'package:flutter/foundation.dart';

class ContactProvider extends ChangeNotifier{
  List<ContactModel> contactList =[];

  final db = DB_HELPER();

  Future<int> UIinsertCall(ContactModel model) async
  {
    final rowId = await db.insertContact(model);
    model.id =rowId;
    contactList.add(model);
    notifyListeners();
    return rowId;
  }

  Future<void> getAllContact() async{
    contactList =await db.getAllModels();
    notifyListeners();
  }

  // favoritecontact

  Future<void> getAllFavoriteContact() async{
    contactList =await db.getAllFavoriteModels();
    notifyListeners();
  }

  Future<int> deleteContact(int id)
  {
    return db.deleteContact(id);
  }

  Future<void> updateFavorite(ContactModel model)  async
  {
    final value = model.favarite ? 0 : 1;
    await db.updatefavorite(model.id, value);
    final index = contactList.indexOf(model);
    contactList[index].favarite = !contactList[index].favarite;
    notifyListeners();
  }

  //last method
Future<ContactModel> getOneRowById(int id){
    return db.getAllModelsById(id);
}

}