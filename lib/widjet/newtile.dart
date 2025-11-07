// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

import 'package:foot_delevery/models/article.dart';

class NewTile extends StatelessWidget {
  const NewTile({Key? key, required this.article}) : super(key: key);
  final Article article;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadiusGeometry.circular(6),
          child: Image.network(article.img!),
        ),
        Text(
          article.title,
          maxLines: 2,
          style: TextStyle(fontWeight: FontWeight.w900),
        ),
        Text(article.subtitle ?? ''),
      ],
    );
  }
}
