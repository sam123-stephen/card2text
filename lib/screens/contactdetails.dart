import 'dart:io';

import 'package:firebeeprojectseven/model/contactModel.dart';
import 'package:firebeeprojectseven/provider/provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher_string.dart';

class ContactDetailsPage extends StatefulWidget {
  static const String routeName = "details";
  int id;
  ContactDetailsPage({super.key,required this.id});

  @override
  State<ContactDetailsPage> createState() => _ContactDetailsPageState();
}

class _ContactDetailsPageState extends State<ContactDetailsPage> {

  late int id;

  @override
  void initState() {
    // TODO: implement initState
    id = widget.id;
    print(id);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green[200],
      appBar: AppBar(
        backgroundColor: Colors.green[700],
        foregroundColor: Colors.white,
        title: Text("DETAILS", style: Theme
            .of(context)
            .textTheme
            .titleLarge!
            .copyWith(color: Colors.white, fontWeight: FontWeight.bold),),

      ),
      body: Consumer<ContactProvider>(
        builder: (context, value, child) =>
            FutureBuilder<ContactModel>(
              future: value.getOneRowById(id),
              builder: (context, snapshot) {
                if (snapshot.hasData) {
                  final model = snapshot.data!;
                  return ListView(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Image.file(File(model.image), width: double.infinity,
                          height: MediaQuery.of(context).size.height*0.50,
                          fit: BoxFit.cover,),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: ListTile(
                          title: Text(model.phone_no, style: Theme
                              .of(context)
                              .textTheme
                              .titleLarge),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(onPressed: () {
                                callPerson(model.phone_no);
                              }, icon: Icon(Icons.call)),
                              IconButton(onPressed: () {
                                smsPerson(model.phone_no);
                              }, icon: Icon(Icons.sms)),
                            ],
                          ),
                          // subtitle: Column(
                          //   children: [
                          //     Row(
                          //       children: [
                          //         Text(model.email),
                          //         IconButton(onPressed: (){
                          //           emailPerson(model.email);
                          //         }, icon: Icon(Icons.email)),
                          //       ],
                          //     ),
                          //     Row(
                          //       children: [
                          //         Text(model.address),
                          //         IconButton(onPressed: (){
                          //           locationPerson(model.address);
                          //         }, icon: Icon(Icons.map)),
                          //       ],
                          //     ),
                          //   ],
                          // ),

                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Text(model.email,style: Theme
                            .of(context)
                            .textTheme
                            .bodyMedium!.copyWith(fontWeight: FontWeight.bold),
                            ),
                            IconButton(onPressed: () {
                              emailPerson(model.email);
                            }, icon: Icon(Icons.email)),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Text(model.address, style: Theme
                                .of(context)
                                .textTheme
                                .bodySmall!.copyWith(fontWeight: FontWeight.bold),
                            ),
                            IconButton(onPressed: () {
                              locationPerson(model.address);
                            }, icon: Icon(Icons.map)),
                          ],
                        ),
                      ),


                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Text(model.website, style: Theme
                                .of(context)
                                .textTheme
                                .bodyMedium!.copyWith(fontWeight: FontWeight.bold),
                            ),
                            IconButton(onPressed: () {
                              websitePerson(model.website);
                            }, icon: Icon(Icons.change_circle)),
                          ],
                        ),
                      ),


                    ],
                  );
                }
                if (snapshot.hasError) {
                  return Center(
                    child: Text("Failed to load data"),
                  );
                }
                return Center(
                  child: CircularProgressIndicator(
                    backgroundColor: Colors.red[300],),
                );
              },

            ),
      ),
    );
  }

  void callPerson(String phone_no) async {
    // how to send our mobile number to our operating system,answer is we need a URL
    final url = "tel:$phone_no";
    if (await canLaunchUrlString(url)) {
      await launchUrlString(url);
    }
    else {
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("couldn'i make a call")));
    }
  }

  void smsPerson(String phone_no) async {
    final url = "sms:$phone_no";
    if (await canLaunchUrlString(url)) {
      await launchUrlString(url);
    }
    else {
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("couldn'i make a sms")));
    }
  }

  void emailPerson(String email) async {
    final url = "mailto:$email";
    if (await canLaunchUrlString(url)) {
      await launchUrlString(url);
    }
    else {
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("couldn'i make a email")));
    }
  }

  void locationPerson(String address) async {
    String url = "";
    if (Platform.isAndroid) {
      url = 'geo:0,0?q=$address';
    }
    else {
      url = "http://maps.apple.com/?q=$address";
    }
    if (await canLaunchUrlString(url)) {
      await launchUrlString(url);
    }
    else {
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("couldn't found the location")));
    }
  }


  void websitePerson(String website) async {
    final url = "https://$website";
    if (await canLaunchUrlString(url)) {
      await launchUrlString(url);
    }
    else {
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("couldn'i make a email")));
    }
  }
}
