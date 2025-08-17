import 'package:firebeeprojectseven/constant/constants.dart';
import 'package:firebeeprojectseven/model/contactModel.dart';
import 'package:firebeeprojectseven/provider/provider.dart';
import 'package:firebeeprojectseven/screens/homeScreen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class FormPage extends StatefulWidget {
  static const String routeName ="form";
  final ContactModel model;
  // step 1
  //recieving the copy through router
  const FormPage({
    super.key,
    required this.model
  });

  @override
  State<FormPage> createState() => _FormPageState();
}

class _FormPageState extends State<FormPage> {
  final _formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final professionController =TextEditingController();
  final emailController =TextEditingController();
  final phoneController =TextEditingController();
  final addressController = TextEditingController();
  final websiteController =TextEditingController();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    nameController.text = widget.model.name;
    professionController.text = widget.model.profession;
    phoneController.text = widget.model.phone_no;
    addressController.text = widget.model.address;
    websiteController.text = widget.model.website;
    emailController.text = widget.model.email;
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    professionController.dispose();
    addressController.dispose();
    websiteController.dispose();
  }

  Widget Extraction(String fields, TextEditingController controller,TextInputType type)
  {
   return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Expanded(
              flex: 1,
              child: Text(fields,style: Theme.of(context).textTheme.bodyMedium,)),
          Expanded(
            flex: 2,
            child: TextFormField(
              keyboardType: type,
              style: TextStyle(color: Colors.black,fontSize: 20,fontWeight: FontWeight.bold),
              controller: controller,
              decoration: InputDecoration(
                labelText: fields,
                border: OutlineInputBorder(),
              ),
              validator: (value)
              {
                if(value == null || value.isEmpty)
                {
                  return " This field should not be empty";
                }
                return null;
              },
            ),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green[200],
      appBar: AppBar(
        foregroundColor: Colors.white,
        backgroundColor: Colors.green[700],
        title: Text("FORM PAGE",style: Theme.of(context).textTheme.titleLarge!.copyWith(color: Colors.white,fontStyle: FontStyle.italic),),
      ),
      body: Padding(
        padding: const EdgeInsets.only(top: 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children:[
            Expanded(
              flex: 2,
              child: Form(
              key:_formKey,
              child: ListView(
               // mainAxisSize: MainAxisSize.min,
              children: [
                Extraction(Details.name,nameController,TextInputType.name),
                Extraction(Details.profession,professionController,TextInputType.name),
                Extraction(Details.phone_no,phoneController,TextInputType.number),
                Extraction(Details.address,addressController,TextInputType.text),
                Extraction(Details.email,emailController,TextInputType.name),
                Extraction(Details.website,websiteController,TextInputType.text),
                //SizedBox(height: 30,),
                // OutlinedButton(
                //     style: ButtonStyle(
                //       padding: MaterialStateProperty.all(
                //         EdgeInsets.symmetric(horizontal: 15, vertical: 14),
                //       ),
                //       backgroundColor: MaterialStateProperty.all(Colors.green),
                //       shape: MaterialStateProperty.all(
                //         RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                //       ),
                //       elevation: MaterialStateProperty.all(8),
                //     ),
                //
                //     onPressed: (){
                //        if(_formKey.currentState!.validate())
                //          {
                //            widget.model.name =nameController.text;
                //            widget.model.profession =professionController.text;
                //            widget.model.phone_no =phoneController.text;
                //            widget.model.email = emailController.text;
                //            widget.model.address = addressController.text;
                //            widget.model.website = websiteController.text;
                //
                //            Provider.of<ContactProvider>(context,listen: false).UIinsertCall(widget.model).then((IDavlue)
                //            {
                //              if(IDavlue>0)
                //              {
                //                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("contact saved")));
                //                context.goNamed(HomePage.routeName);
                //              }
                //            }).catchError((error){
                //              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("contact saved")));
                //            }
                //            );
                //          }
                //        // Provider.of<ContactProvider>(context,listen: false).UIinsertCall(widget.model).then((IDavlue)
                //        // {
                //        //   if(IDavlue>0)
                //        // {
                //        //   ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("contact saved")));
                //        //   context.goNamed(HomePage.routeName);
                //        // }
                //        // }).catchError((error){
                //        //   ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("contact saved")));
                //        // }
                //        // );
                //     }, child: Text("SAVE CONTACT",style: Theme.of(context).textTheme.bodyLarge!.copyWith(color: Colors.white),)
                // )
              ],
                      )
                      ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: OutlinedButton(
                  style: ButtonStyle(
                    padding: MaterialStateProperty.all(
                      EdgeInsets.symmetric(horizontal: 15, vertical: 14),
                    ),
                    backgroundColor: MaterialStateProperty.all(Colors.green),
                    shape: MaterialStateProperty.all(
                      RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                    elevation: MaterialStateProperty.all(8),
                  ),

                  onPressed: (){
                    if(_formKey.currentState!.validate())
                    {
                      widget.model.name =nameController.text;
                      widget.model.profession =professionController.text;
                      widget.model.phone_no =phoneController.text;
                      widget.model.email = emailController.text;
                      widget.model.address = addressController.text;
                      widget.model.website = websiteController.text;

                      Provider.of<ContactProvider>(context,listen: false).UIinsertCall(widget.model).then((IDavlue)
                      {
                        if(IDavlue>0)
                        {
                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("contact saved")));
                          context.goNamed(HomePage.routeName);
                        }
                      }).catchError((error){
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("contact saved")));
                      }
                      );
                    }

                  }, child: Text("SAVE CONTACT",style: Theme.of(context).textTheme.bodyLarge!.copyWith(color: Colors.white),)
              ),
            )
        ],
        ),
      ),
    );
  }

}

