import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:toku/models/pharse_model.dart';

class PhrasesContainer extends StatelessWidget {
  const PhrasesContainer({Key? key, required this.object}) : super(key: key);
  final PhrasesModel object;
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
          Column(
            children: [
              Text(
                object.jppharse,
                style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black),
              ),
              Text(
                object.enPhrases,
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
