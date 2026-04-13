import 'package:flutter/material.dart';
import 'package:toku/components/categori_container.dart';
import 'package:toku/screens/family.dart';
import 'package:toku/screens/numbers.dart';
import 'package:toku/screens/colors_page.dart';
import 'package:toku/screens/pharses.dart';

class HomePage extends StatelessWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF9CAFAA),
      appBar: AppBar(
        title: const Text('Toku'),
      ),
      body: SizedBox(
        width: double.infinity,
        child: Column(
          children: [
            CategoriContainer(
              categoryName: 'Numbers',
              categoryColor: const Color(0xFFD6A99D),
              navigation: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const Numbers()),
                );
              },
            ),
            CategoriContainer(
              categoryName: 'Family',
              categoryColor: const Color(0xFFD6DAC8),
              navigation: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const Family()),
                );
              },
            ),
            CategoriContainer(
              categoryName: 'Colors',
              categoryColor: const Color(0xFFD6A99D),
              navigation: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const Colors_page()),
                );
              },
            ),
            CategoriContainer(
              categoryName: 'Phrases',
              categoryColor: const Color(0xFFD6DAC8),
              navigation: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const Phrases()),
                );
              },
            )
          ],
        ),
      ),
    );
  }
}
