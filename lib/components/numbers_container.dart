import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:toku/models/number_model.dart';
import 'package:audioplayers/audioplayers.dart';

class NumbersContainer extends StatelessWidget {
  const NumbersContainer({Key? key, required this.object}) : super(key: key);
  final NumbersModel object;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      width: double.infinity,
      height: 100.0,
      margin: const EdgeInsets.all(10),
      decoration: const BoxDecoration(
        color: Color(0xFFFBF3D5),
        borderRadius: BorderRadius.all(Radius.circular(8)),
      ),
      child: Row(
        children: [
          Image.asset(
            object.image,
            width: 60,
            height: 60,
          ),
          const SizedBox(width: 16.0),
          Column(
            children: [
              Text(
                object.jpName,
                style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black),
              ),
              Text(
                object.enName,
                style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black),
              ),
            ],
          ),
          const Spacer(),
          IconButton(
              onPressed: () {
                final Plays = AudioPlayer();
                Plays.play(AssetSource(object.sound));
              },
              icon: const Icon(Icons.voice_chat))
        ],
      ),
    );
  }
}
