// ignore_for_file: must_be_immutable, file_names, use_key_in_widget_constructors, prefer_const_constructors, non_constant_identifier_names, avoid_types_as_parameter_names

import 'package:flutter/material.dart';
import 'package:news_app/Models/card.dart';
import 'package:news_app/Screens/CategoryScreen.dart';

import 'package:news_app/componants/CategoryCard.dart';

class CategoryList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final List<card> cards = [
      card(
          image: 'assets/images/technology.jpeg',
          text: 'Technology',
          onTap: () {
            Navigator.push(context, MaterialPageRoute(builder: (context) {
              return Categoryscreen(category: 'technology');
            }));
          }),
      card(
          image: 'assets/images/sport.webp',
          text: 'Sport',
          onTap: () {
            Navigator.push(context, MaterialPageRoute(builder: (context) {
              return Categoryscreen(category: 'sport');
            }));
          }),
      card(
          image: 'assets/images/general.webp',
          text: 'General',
          onTap: () {
            Navigator.push(context, MaterialPageRoute(builder: (context) {
              return Categoryscreen(category: 'palestine');
            }));
          }),
      card(
          image: 'assets/images/health.jpg',
          text: 'Health',
          onTap: () {
            Navigator.push(context, MaterialPageRoute(builder: (context) {
              return Categoryscreen(category: 'health');
            }));
          }),
      card(
          image: 'assets/images/sciences.jpg',
          text: 'Science',
          onTap: () {
            Navigator.push(context, MaterialPageRoute(builder: (context) {
              return Categoryscreen(category: 'science');
            }));
          }),
      card(
          image: 'assets/images/entertainment.webp',
          text: 'Entertainment',
          onTap: () {
            Navigator.push(context, MaterialPageRoute(builder: (context) {
              return Categoryscreen(category: 'netflix');
            }));
          }),
      card(
          image: 'assets/images/businessA.jpg',
          text: 'Business',
          onTap: () {
            Navigator.push(context, MaterialPageRoute(builder: (context) {
              return Categoryscreen(category: 'bitcoin');
            }));
          })
    ];
    return Container(
      margin: EdgeInsets.only(top: 12),
      height: 125,
      //by default it will take all trhe height since the scroll is horizontal
      child: ListView.builder(
          physics: BouncingScrollPhysics(),
          scrollDirection: Axis.horizontal,
          itemCount: cards.length,
          itemBuilder: (BuildContext, i) {
            return Categorycard(info: cards[i]);
          }),
    );
  }
}
