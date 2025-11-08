// ignore_for_file: must_be_immutable, file_names, use_key_in_widget_constructors, prefer_const_constructors, sort_child_properties_last

import 'package:flutter/material.dart';
import 'package:news_app/Models/card.dart';
import 'package:news_app/componants/text.dart';

class Categorycard extends StatelessWidget {
  Categorycard({required this.info});
  card info;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: info.onTap,
      child: Container(
        margin: EdgeInsets.only(left: 16),
        alignment: Alignment.center,
        child: CardText(text: info.text),
        width: 190,
        height: 125,
        decoration: BoxDecoration(
            image: DecorationImage(
                image: AssetImage(info.image), fit: BoxFit.fill),
            borderRadius: BorderRadius.all(Radius.circular(9))),
      ),
    );
  }
}
