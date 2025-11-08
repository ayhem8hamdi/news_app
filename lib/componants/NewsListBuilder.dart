// ignore_for_file: file_names, prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:news_app/Models/articleModel.dart';
import 'package:news_app/componants/Newslist.dart';
import 'package:news_app/services/news.dart';

class NewsListBuilder extends StatefulWidget {
  const NewsListBuilder({
    super.key,
  });

  @override
  State<NewsListBuilder> createState() => _NewsListBuilderState();
}

class _NewsListBuilderState extends State<NewsListBuilder> {
  List<Article> art = [];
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
      art = article;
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
        : art.isNotEmpty
            ? Newsliste(art: art)
            : SliverToBoxAdapter(
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 210),
                    child: Text(
                      'Oops there are a problem',
                      style: TextStyle(fontSize: 30, color: Colors.grey),
                    ),
                  ),
                ),
              );
  }
}
