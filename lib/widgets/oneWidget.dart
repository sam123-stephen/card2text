import 'package:flutter/material.dart';

class cardWidget extends StatelessWidget {
  String eachLines;

  cardWidget({
    super.key,
    required this.eachLines
  });

  @override
  Widget build(BuildContext context) {
    return LongPressDraggable(
      data: eachLines,
      dragAnchorStrategy: childDragAnchorStrategy,
      child: Padding(
        padding: const EdgeInsets.all(4.0),
        child: Chip(
          backgroundColor: Colors.green[500],
          shadowColor: Colors.green[800],
          elevation: 5.0,
          label: Text(eachLines,
            style: Theme.of(context).textTheme.bodyLarge!.copyWith(fontSize: 20,color: Colors.white,fontWeight: FontWeight.bold),
          ),
        ),
      ),
      feedback: Container(
        padding: EdgeInsets.all(4),
        key: GlobalKey(),
        decoration: BoxDecoration(

          color: Colors.white,
          borderRadius: BorderRadius.circular(4),
        ),
        child: Text(eachLines,style: Theme.of(context).textTheme.bodyMedium!.copyWith(color: Colors.black,fontStyle: FontStyle.italic),),
      ),
    );
  }
}
