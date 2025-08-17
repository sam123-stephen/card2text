import 'package:flutter/material.dart';

class DroppedWidget extends StatefulWidget {
  String property;
  Function(String,String)  onDrop;
  DroppedWidget({
    super.key,
    required this.property,
    required this.onDrop
  });

  @override
  State<DroppedWidget> createState() => _DroppedWidgetState();
}

class _DroppedWidgetState extends State<DroppedWidget> {

String DropItem ="";

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(5.0),
      child: Row(
        children: [
          Expanded(
              flex: 1,
              child: Text(widget.property),
          ),
          Expanded(
              flex: 2,
              child: DragTarget<String>(
                  builder: (context, candidateData, rejectedData) => Container(
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(border: candidateData.isNotEmpty? Border.all(
                        width: 4.0,
                        color: Colors.black): Border.all(color: Colors.grey)),
                    child: Row(
                      children: [
                        Expanded(
                            child: Text(DropItem.isEmpty?"dropHere":DropItem)
                        ),
                     if(DropItem.isNotEmpty)
                       InkWell(
                         onTap: () {
                          setState(() {
                            DropItem ='';
                          });
                         },
                         child: Icon(Icons.close, color: Colors.red[200],),
                       ),
                      ],
                    ),
                  ) ,
                onAccept: (Droppedvalue){
                    setState(() {
                      if(DropItem.isEmpty)
                        {
                          DropItem=Droppedvalue;
                        }
                      else{
                        DropItem += Droppedvalue;
                      }
                    });
                    widget.onDrop(widget.property,DropItem);
                },
              )
          )
        ],
      ),
    ) ;
  }
}
