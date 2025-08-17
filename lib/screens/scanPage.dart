import 'dart:io';

import 'package:firebeeprojectseven/constant/constants.dart';
import 'package:firebeeprojectseven/model/contactModel.dart';
import 'package:firebeeprojectseven/screens/formPage.dart';
import 'package:firebeeprojectseven/widgets/oneWidget.dart';
import 'package:firebeeprojectseven/widgets/twoWidget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:go_router/go_router.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'package:image_picker/image_picker.dart';

class Scanpage extends StatefulWidget {
  static const String routeName = 'scan';

  const Scanpage({super.key});

  @override
  State<Scanpage> createState() => _ScanpageState();
}

List<String> informationList = [];

class _ScanpageState extends State<Scanpage> {
  List<String> lines = [];
  bool isScanOver = false;

  String name = "";
  String profession = "";
  String email = "";
  String address = "";
  String website = "";
  String phone_no = "";
  String image = "";

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: Colors.green[200],
      appBar: AppBar(
        actions: [
          IconButton(
            onPressed:
                image.isEmpty
                    ? null
                    : () {
                      final contact = ContactModel(
                        name: name,
                        profession: profession,
                        phone_no: phone_no,
                        email: email,
                        address: address,
                        website: website,
                        image: image
                      );
                      context.goNamed(FormPage.routeName,extra: contact);
                    },
            icon: Icon(Icons.save, size: 20),
          ),
        ],
        foregroundColor: Colors.white,
        backgroundColor: Colors.green[700],
        title: Text(
          "Scan Page",
          style: Theme.of(context).textTheme.titleLarge!.copyWith(
            color: Colors.white,
            fontStyle: FontStyle.italic,
          ),
        ),
      ),
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              width: double.infinity,
              height: height * 0.20,
              decoration: BoxDecoration(
                color: Colors.green[600],
                border: Border.all(color: Colors.black, width: 3.0),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: TextButton.icon(
                      onPressed: () {
                        getImage(ImageSource.camera);
                      },
                      label: Text(
                        "CAMERA",
                        style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      icon: Icon(
                        Icons.camera_alt,
                        size: 50,
                        color: Colors.white,
                      ),
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: TextButton.icon(
                      onPressed: () {
                        getImage(ImageSource.gallery);
                      },
                      label: Text(
                        "GALLERY",
                        style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      icon: Icon(
                        Icons.photo_album_rounded,
                        size: 50,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          if (isScanOver)
            Card(
              surfaceTintColor:Colors.green[300],
              elevation: 5.0,
              shadowColor: Colors.green[700],
              child: Padding(
                padding: EdgeInsets.all(8.0),
                child: Column(
                  children: [
                    DroppedWidget(
                      property: Details.name,
                      onDrop: getDroppedItems,
                    ),
                    DroppedWidget(
                      property: Details.profession,
                      onDrop: getDroppedItems,
                    ),
                    DroppedWidget(
                      property: Details.email,
                      onDrop: getDroppedItems,
                    ),
                    DroppedWidget(
                      property: Details.phone_no,
                      onDrop: getDroppedItems,
                    ),
                    DroppedWidget(
                      property: Details.address,
                      onDrop: getDroppedItems,
                    ),
                    DroppedWidget(
                      property: Details.website,
                      onDrop: getDroppedItems,
                    ),
                  ],
                ),
              ),
            ),
          if (isScanOver)
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Text(
                Details.hint,
                style: Theme.of(context).textTheme.bodySmall!.copyWith(
                  color: Colors.red[300],
                  fontSize: 20,
                ),
              ),
            ),
          Wrap(
            children: lines.map((line) => cardWidget(eachLines: line)).toList(),
          ),
        ],
      ),
    );
  }

  void getImage(ImageSource anysource) async {
    // this line either pick the image from gallery or from camera
    final XFile = await ImagePicker().pickImage(source: anysource);

    if (XFile != null) {
      setState(() {
        image = XFile.path;
      });

      EasyLoading.show(status: "processing...");
      // step 1 model want to read the image
      //model has been created
      final textModel = TextRecognizer(script: TextRecognitionScript.latin);
      //now testing the model whether the model is working correctly or not
      // that recognizedText contain only a block of lines, that means each block contain two lines
      final recognizedText = await textModel.processImage(
        InputImage.fromFile(File(XFile.path)),
      );
      EasyLoading.dismiss();

      for (var block in recognizedText.blocks) {
        for (var line in block.lines) {
          informationList.add(line.text);
        }
      }
      print(informationList);

      setState(() {
        lines = informationList;
        isScanOver = true;
      });
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("image not picked")));
    }
  }

  getDroppedItems(String property, String droppedValue) {
    switch (property) {
      case Details.name:
        name = droppedValue;
        break;
      case Details.profession:
        profession = droppedValue;
        break;
      case Details.phone_no:
        phone_no = droppedValue;
        break;
      case Details.email:
        email = droppedValue;
        break;
      case Details.address:
        address = droppedValue;
        break;
      case Details.website:
        website = droppedValue;
        break;
    }
  }
}
