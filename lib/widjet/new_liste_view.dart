import 'package:flutter/material.dart';
import 'package:foot_delevery/models/article.dart';

import 'package:foot_delevery/widjet/newtile.dart';

class Newlistview extends StatelessWidget {
  final List<Article> article;
  Newlistview({required this.article});
  @override
  Widget build(BuildContext context) {
    return SliverList(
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
