// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

import 'package:foot_delevery/models/article.dart';
//import 'package:foot_delevery/models/article.dart';
//import 'package:foot_delevery/models/holde.dart';
import 'package:foot_delevery/service/new_service.dart';
import 'package:foot_delevery/widjet/new_liste_view.dart';

class Newlistviewbuild extends StatefulWidget {
  const Newlistviewbuild({Key? key, required this.category}) : super(key: key);
  final String category;
  @override
  State<Newlistviewbuild> createState() => _NewlistviewbuildState();
}

class _NewlistviewbuildState extends State<Newlistviewbuild> {
  /*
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
  */
  var futtur;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    futtur = Newservice(dio: Dio()).getNewdata(category: widget.category);
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Article>>(
      future: futtur,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return SnackBar(content: Text('error data'));
        } else if (snapshot.hasData) {
          return Newlistview(article: snapshot.data!);
        } else {
          return SliverToBoxAdapter(
            child: Center(child: CircularProgressIndicator()),
          );
        }
      },
    );
    /*
    isloading
        ? SliverToBoxAdapter(child: Center(child: CircularProgressIndicator()))
        : Newlistview(article: article);
        */
  }
}
