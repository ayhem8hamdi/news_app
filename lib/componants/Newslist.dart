// ignore_for_file: unused_local_variable, file_names, unused_import

import 'package:flutter/material.dart';
import 'package:news_app/Models/articleModel.dart';
import 'package:news_app/componants/NewsComp.dart';
import 'package:news_app/services/news.dart';

// ignore: must_be_immutable
class Newsliste extends StatelessWidget {
  List<Article> art = [];
  Newsliste({super.key, required this.art});

  @override
  Widget build(BuildContext context) {
    return SliverList(
        delegate:
            SliverChildBuilderDelegate(childCount: art.length, (context, i) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Newscomp(art: art[i]),
      );
    }));
  }
}
