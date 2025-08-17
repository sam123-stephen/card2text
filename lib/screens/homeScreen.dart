import 'package:firebeeprojectseven/provider/provider.dart';
import 'package:firebeeprojectseven/screens/contactdetails.dart';
import 'package:firebeeprojectseven/screens/scanPage.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  static const routeName ="/";
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedIndex =0;

  @override
  void didChangeDependencies() {
    // TODO: implement didChangeDependencies
    Provider.of<ContactProvider>(context,listen:false).getAllContact();
    super.didChangeDependencies();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green[200],
      appBar: AppBar(
        backgroundColor: Colors.green[700],
        title: Text("CONTACT APP",style: Theme.of(context).textTheme.titleLarge!.copyWith(color: Colors.white,fontStyle: FontStyle.italic),),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.green[700],
        shape: CircleBorder(),
        onPressed: (){
          context.goNamed(Scanpage.routeName);
        },child: Icon(Icons.add,color: Colors.white,),),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

      bottomNavigationBar: BottomAppBar(
        padding: EdgeInsets.zero,
        shape: CircularNotchedRectangle(),
        notchMargin: 10,
        clipBehavior: Clip.antiAlias,
        child: BottomNavigationBar(
          selectedItemColor: Colors.white,
          backgroundColor: Colors.green[700],
            onTap: (index){
            setState(() {
              selectedIndex =index;
            });
            _getContacts();
            },
            currentIndex:selectedIndex,
            items:[
              BottomNavigationBarItem(icon: Icon(Icons.person,color: Colors.white,),label: "all contacts"),
              BottomNavigationBarItem(icon: Icon(Icons.favorite,color: Colors.white,),label: "favorite"),
            ]
        ),
      ),

body: Consumer<ContactProvider>(
  builder: (context, value, child) => ListView.builder(
       itemCount: value.contactList.length,
      itemBuilder: (context, index) {
        final model = value.contactList[index];
        return Dismissible(
          //confirmDismiss is used to delete the contact in UI alone ,but not in database
          confirmDismiss: showMsg,
          //onDismiss is used to delete the contact in database,that means completely deleted,this is work only when the  confirmDismiss return true.
          onDismissed: (_) async{
            await value.deleteContact(model.id);
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("DELETED SUCCESSFULLY IN DATABASE")));
          },
          key: UniqueKey(),
          direction: DismissDirection.endToStart,
          background: Container(
            padding: EdgeInsets.only(right: 20),
            alignment: FractionalOffset.centerRight,
            color: Colors.red[300],
            child: Icon(Icons.delete,size: 20,color: Colors.white,),
          ),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: ListTile(
              tileColor: Colors.green[500],
              onTap: (){
                context.goNamed(ContactDetailsPage.routeName,extra: model.id);
              },
              title: Text(model.name,style: Theme.of(context).textTheme.bodyLarge!.copyWith(color: Colors.black,fontWeight: FontWeight.bold),),
              subtitle: Text(model.profession,style: Theme.of(context).textTheme.bodyMedium!.copyWith(color: Colors.black,fontWeight: FontWeight.bold)),
              trailing: IconButton(onPressed: (){
                 value.updateFavorite(model);
              }, icon: Icon(model.favarite ? Icons.favorite : Icons.favorite_outline)),
            ),
          ),
        );
      },
  ),
),
    );
  }

  Future<bool?> showMsg(DismissDirection direction) {
    return showDialog(context: context, builder: (context) => AlertDialog(
      title: Text("DELETE",style: Theme.of(context).textTheme.bodyLarge,),
      content: Text("are you sure to delete",style: Theme.of(context).textTheme.bodyMedium,),
      actions: [
        TextButton(onPressed: (){
          context.pop(true);
        }, child: Text("OK")),
        TextButton(onPressed: (){
          context.pop(false);
        }, child: Text("NO")),
      ],

    ),
    );
  }

  void _getContacts() {
    switch(selectedIndex)
        {
      case 0:
        Provider.of<ContactProvider>(context,listen: false).getAllContact();
        break;
      case 1:
        Provider.of<ContactProvider>(context,listen: false).getAllFavoriteContact();
        break;
        }
  }
}
