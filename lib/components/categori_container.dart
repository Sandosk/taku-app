import 'package:flutter/material.dart';

class CategoriContainer extends StatelessWidget {
  const CategoriContainer(
      {Key? key, this.categoryName, this.categoryColor, this.navigation})
      : super(key: key);
  final String? categoryName;
  final Color? categoryColor;
  final VoidCallback? navigation;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        navigation!();
      },
      child: Container(
        padding: const EdgeInsets.all(16.0),
        width: double.infinity,
        height: 100.0,
        margin: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: categoryColor,
          borderRadius: const BorderRadius.all(Radius.circular(8)),
        ),
        child: Text(
          categoryName!,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16.0,
          ),
        ),
      ),
    );
  }
}
