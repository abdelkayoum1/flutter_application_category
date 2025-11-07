// ignore_for_file: public_member_api_docs, sort_constructors_first
/*
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

import 'package:foot_delevery/models/article.dart';
import 'package:foot_delevery/service/new_service.dart';
import 'package:foot_delevery/widjet/newtile.dart';

class Newlistview extends StatefulWidget {
  final Article article;
  const Newlistview({Key? key, required this.article}) : super(key: key);

  @override
  State<Newlistview> createState() => _NewlistviewState();
}

class _NewlistviewState extends State<Newlistview> {
  List<Article> article = [];
  bool isloading = true;
  @override
  void initState() {
    super.initState();
    getgeneralnews();
  }

  Future<void> getgeneralnews() async {
    article = await Newservice(dio: Dio()).getNewdata();
    isloading = false;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return isloading
        ? SliverToBoxAdapter(
            child: Center(
              child: CircularProgressIndicator(color: Colors.black),
            ),
          )
        : SliverList(
            delegate: SliverChildBuilderDelegate(childCount: article.length, (
              context,
              index,
            ) {
              return Padding(
                padding: const EdgeInsets.only(top: 8.0),
                child: NewTile(article: article[index]),
              );
            }),
          );
  }
}
*/
