import 'package:flutter/material.dart';
import 'package:foot_delevery/models/categoryvard.dart';
import 'package:foot_delevery/models/modelcategory.dart';

// ignore: must_be_immutable
class CategoryListview extends StatelessWidget {
  CategoryListview({super.key});

  List<ModelCategory> list = [
    ModelCategory(img: 'assets/images/business.png', name: 'Business'),
    ModelCategory(img: 'assets/images/entertaiment.png', name: 'Entertainment'),
    ModelCategory(img: 'assets/images/general.png', name: 'General'),
    ModelCategory(img: 'assets/images/health.png', name: 'Health'),
  ];
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: list.length,
        itemBuilder: (BuildContext context, int index) {
          return CategoryCard(category: list[index]);
        },
      ),
    );
  }
}
