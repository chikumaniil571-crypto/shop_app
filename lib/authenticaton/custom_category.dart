import 'package:flutter/material.dart';

class CustomCategory extends StatelessWidget {
final Color color;
final String tittleText;

  const CustomCategory({super.key, required this.color, required this.tittleText});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 4,horizontal: 10),
      margin: EdgeInsets.only(right: 12),
      decoration: BoxDecoration(
        border: Border.all(
            color:color
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(tittleText,style: TextStyle(color: color),),
    );
  }
}


