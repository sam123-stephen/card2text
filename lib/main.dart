import 'package:firebeeprojectseven/model/contactModel.dart';
import 'package:firebeeprojectseven/provider/provider.dart';
import 'package:firebeeprojectseven/screens/contactdetails.dart';
import 'package:firebeeprojectseven/screens/formPage.dart';
import 'package:firebeeprojectseven/screens/homeScreen.dart';
import 'package:firebeeprojectseven/screens/scanPage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

void main()
{
  runApp(ChangeNotifierProvider(
      create: (context) => ContactProvider(),
      child: MyApp()));
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(

      debugShowCheckedModeBanner: false,
     // home: HomePage(),
      routerConfig:_router,
      builder: EasyLoading.init(),

    );
  }
  final _router = GoRouter(
      routes: [
    GoRoute(path: HomePage.routeName,name: HomePage.routeName,builder: (context, state) => HomePage(),
      routes: [
        GoRoute(path:ContactDetailsPage.routeName,name: ContactDetailsPage.routeName,builder: (context, state) => ContactDetailsPage(id: state.extra! as int),),
        GoRoute(path: Scanpage.routeName,name: Scanpage.routeName,builder: (context, state) => Scanpage(),
        routes: [
          GoRoute(path: FormPage.routeName,name: FormPage.routeName,builder: (context,state)=> FormPage(model: state.extra! as ContactModel),),
        ]
        ),
       ]

      )
      ]
  );
}
