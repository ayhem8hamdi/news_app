// ignore_for_file: unused_local_variable, file_names, prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:news_app/Models/articleModel.dart';
import 'package:news_app/componants/Newslist.dart';

import 'package:news_app/services/news.dart';

class Newslist extends StatefulWidget {
  const Newslist({super.key});

  @override
  State<Newslist> createState() => _NewslistState();
}

class _NewslistState extends State<Newslist> {
  List<Article> arti = [];
  bool isLoading = true;
  @override
  void initState() {
    super.initState();
    getGeneralNews();
  }

  Future<void> getGeneralNews() async {
    final article = await News(newsType: 'bitcoin').getNews();
    isLoading = false;
    setState(() {
      arti = article;
    });
  }

  @override
  Widget build(BuildContext context) {
    return isLoading
        ? SliverToBoxAdapter(
            child: Container(
                margin: EdgeInsets.only(top: 250),
                alignment: Alignment.center,
                child: CircularProgressIndicator()))
        : Newsliste(art: arti);
  }
}
