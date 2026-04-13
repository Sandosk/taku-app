import 'package:flutter/material.dart';
import 'package:toku/models/number_model.dart';
import 'package:toku/components/numbers_container.dart';

class Family extends StatelessWidget {
  const Family({Key? key}) : super(key: key);

  final List<NumbersModel> familyMembers = const [
    NumbersModel(
      image: 'assets/images/family_members/family_father.png',
      jpName: 'Chichioya',
      enName: 'father',
      sound: 'sounds/family_members/father.wav',
    ),
    NumbersModel(
      image: 'assets/images/family_members/family_mother.png',
      jpName: 'Haha',
      enName: 'mother',
      sound: 'sounds/family_members/mother.wav',
    ),
    NumbersModel(
      image: 'assets/images/family_members/family_son.png',
      jpName: 'Musuko',
      enName: 'son',
      sound: 'sounds/family_members/son.wav',
    ),
    NumbersModel(
      image: 'assets/images/family_members/family_daughter.png',
      jpName: 'Musume',
      enName: 'daughter',
      sound: 'sounds/family_members/daughter.wav',
    ),
    NumbersModel(
      image: 'assets/images/family_members/family_grandfather.png',
      jpName: 'Ojīsan',
      enName: 'grandfather',
      sound: 'sounds/family_members/grand father.wav',
    ),
    NumbersModel(
      image: 'assets/images/family_members/family_grandmother.png',
      jpName: 'Sobo',
      enName: 'grandmother',
      sound: 'sounds/family_members/grand mother.wav',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFD6A99D),
      appBar: AppBar(
        title: const Text('Family'),
      ),
      body: ListView.builder(
          itemCount: familyMembers.length,
          itemBuilder: (context, num) {
            return NumbersContainer(
              object: familyMembers[num],
            );
          }),
    );
  }
}
