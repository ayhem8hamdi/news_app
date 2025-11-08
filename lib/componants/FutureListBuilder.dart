// ignore_for_file: file_names, prefer_const_constructors, prefer_typing_uninitialized_variables, must_be_immutable, non_constant_identifier_names, use_key_in_widget_constructors

import 'package:flutter/material.dart';
import 'package:news_app/componants/Newslist.dart';
import 'package:news_app/services/news.dart';
import 'package:news_app/Models/articleModel.dart';

class Futurelistbuilder extends StatefulWidget {
  Futurelistbuilder({required this.Newstype});
  String Newstype;

  @override
  State<Futurelistbuilder> createState() => _FuturelistbuilderState();
}

class _FuturelistbuilderState extends State<Futurelistbuilder> {
  var future;
  @override
  void initState() {
    super.initState();
    future = News(newsType: widget.Newstype).getNews();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Article>>(
      future: future,
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          return Newsliste(art: snapshot.data!);
        } else if (snapshot.hasError) {
          return SliverToBoxAdapter(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.only(top: 210),
                child: Text(
                  'Oops there are a problems',
                  style: TextStyle(fontSize: 30, color: Colors.grey),
                ),
              ),
            ),
          );
        } else if (snapshot.connectionState == ConnectionState.waiting) {
          return SliverToBoxAdapter(
            child: Container(
              margin: EdgeInsets.only(top: 250),
              alignment: Alignment.center,
              child: CircularProgressIndicator(),
            ),
          );
        } else {
          return SliverToBoxAdapter(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.only(top: 210),
                child: Text(
                  'No Data',
                  style: TextStyle(fontSize: 30, color: Colors.grey),
                ),
              ),
            ),
          );
        }
      },
    );
  }
}
