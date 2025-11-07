//import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
//import 'package:foot_delevery/models/article.dart';
import 'package:foot_delevery/models/new_list_view_builder.dart';
//import 'package:foot_delevery/service/new_service.dart';
import 'package:foot_delevery/widjet/CategoryListview.dart';
//import 'package:foot_delevery/widjet/new_liste_view.dart';
//import 'package:foot_delevery/widjet/newtile.dart';
//import 'package:foot_delevery/widjet/newtile.dart';

//import 'package:foot_delevery/widjet/CategoryListview.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,

        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('News', style: TextStyle(color: Colors.black)),
            Text('Cloud', style: TextStyle(color: Colors.orange)),
          ],
        ),
      ),
      body: // CategoryListview(),
          //Newlistview(),
          Padding(
            padding: const EdgeInsets.all(18.0),
            child: CustomScrollView(
              //  physics: BouncingScrollPhysics(),
              slivers: [
                SliverToBoxAdapter(child: CategoryListview()),

                SliverToBoxAdapter(child: SizedBox(height: 10)),
                Newlistviewbuild(category: 'health'),
              ],
            ),
          ),
    );
  }
}
