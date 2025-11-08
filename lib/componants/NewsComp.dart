// ignore_for_file: file_names, duplicate_ignore, prefer_const_constructors, use_key_in_widget_constructors

// ignore_for_file: file_names

// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'package:news_app/Models/articleModel.dart';
import 'package:cached_network_image/cached_network_image.dart';

// ignore: must_be_immutable
class Newscomp extends StatelessWidget {
  Newscomp({required this.art});
  Article art;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 20,
        ),
        ClipRRect(
            borderRadius: BorderRadius.circular(9),
            child: CachedNetworkImage(
              imageUrl: art.image ??
                  'https://i0.wp.com/learn.onemonth.com/wp-content/uploads/2017/08/1-10.png?fit=845%2C503&ssl=1',
              fit: BoxFit.cover,
              placeholder: (context, url) => CircularProgressIndicator(),
                errorWidget: (context, url, error) => Container(
    width: 50,
    height: 50,
    color: Colors.grey[300],
    child: Icon(Icons.error, color: Colors.red),
  ),
              fadeInDuration: Duration(milliseconds: 500),
            )),
        SizedBox(
          height: 12,
        ),
        Container(
          alignment: Alignment.center,
          width: double.infinity,
          margin: EdgeInsets.symmetric(horizontal: 20),
          child: Text(
            art.title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
                fontSize: 20,
                color: Colors.black,
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w500),
          ),
        ),
        SizedBox(
          height: 4,
        ),
        Container(
          alignment: Alignment.center,
          width: double.infinity,
          margin: EdgeInsets.symmetric(horizontal: 20),
          child: Text(
            art.subtitle ?? "There aren't any description for this news",
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
                fontSize: 16, color: Colors.grey, fontFamily: 'Poppins'),
          ),
        )
      ],
    );
  }
}
