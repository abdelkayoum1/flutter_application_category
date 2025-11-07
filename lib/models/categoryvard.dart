import 'package:flutter/material.dart';
import 'package:foot_delevery/models/modelcategory.dart';
import 'package:foot_delevery/widjet/categoryview.dart';

class CategoryCard extends StatelessWidget {
  final ModelCategory category;
  CategoryCard({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => Categoryview(category: category.name),
          ),
        );
      },
      child: Padding(
        padding: const EdgeInsets.only(right: 8.0),

        child: Container(
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: Colors.red,
            borderRadius: BorderRadius.circular(16),
            image: DecorationImage(
              fit: BoxFit.fill,
              image: AssetImage(category.img),
            ),
          ),

          width: 200,
          height: 100,

          child: Text(
            category.name,
            style: TextStyle(color: Colors.white, fontSize: 20),
          ),
        ),
      ),
    );
  }
}
