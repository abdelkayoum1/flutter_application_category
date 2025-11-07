// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

import 'package:foot_delevery/models/new_list_view_builder.dart';

class Categoryview extends StatelessWidget {
  const Categoryview({Key? key, required this.category}) : super(key: key);
  final String category;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(slivers: [Newlistviewbuild(category: category)]),
    );
  }
}
