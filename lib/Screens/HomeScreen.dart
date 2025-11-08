// ignore_for_file: file_names, unused_import, must_be_immutable, prefer_const_constructors_in_immutables, prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:news_app/Models/articleModel.dart';
import 'package:news_app/Models/card.dart';
import 'package:news_app/componants/CategoryCard.dart';
import 'package:news_app/componants/CategoryListBuilder.dart';
import 'package:news_app/componants/FutureListBuilder.dart';
import 'package:news_app/componants/NewsComp.dart';
import 'package:news_app/componants/NewsListBuilder.dart';
import 'package:news_app/componants/Newslist.dart';
import 'package:news_app/services/news.dart';

class Homescreen extends StatelessWidget {
  Homescreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'News',
              style:
                  TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.bold),
            ),
            Text(
              'Cloud',
              style: TextStyle(
                  color: Colors.orange,
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.bold),
            )
          ],
        ),
      ),
      body: CustomScrollView(
        physics: BouncingScrollPhysics(),
        slivers: [
          SliverToBoxAdapter(
            child: CategoryList(),
          ),
          SliverToBoxAdapter(
            child: SizedBox(
              height: 18,
            ),
          ),
          Futurelistbuilder(Newstype: 'general')
        ],
      ),
    );
  }
}
