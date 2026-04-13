import 'package:flutter/material.dart';
import 'package:toku/components/pharses_container.dart';
import 'package:toku/models/pharse_model.dart';

class Phrases extends StatelessWidget {
  const Phrases({Key? key}) : super(key: key);
  final List<PhrasesModel> allPhrases = const [
    PhrasesModel(
      sound: 'sounds/phrases/are_you_coming.wav',
      jppharse: 'Kimasu ka',
      enPhrases: 'Are you coming',
    ),
    PhrasesModel(
      sound: 'sounds/phrases/dont_forget_to_subscribe.wav',
      jppharse: 'Kōdoku suru koto o wasurenai de kudasai',
      enPhrases: 'Dont forget to subscribe',
    ),
    PhrasesModel(
      sound: 'sounds/phrases/how_are_you_feeling.wav',
      jppharse: 'Go kibun wa ikaga desuka',
      enPhrases: 'How are you feeling?',
    ),
    PhrasesModel(
      sound: 'sounds/phrases/i_love_programming.wav',
      jppharse: 'Watashi Puroguramingu ga daisuki desu',
      enPhrases: 'I love programming',
    ),
    PhrasesModel(
      sound: 'sounds/phrases/i_love_anime.wav',
      jppharse: 'Watashi wa anime ga daisuki desu',
      enPhrases: 'I love anime',
    ),
    PhrasesModel(
      sound: 'sounds/phrases/programming_is_easy.wav',
      jppharse: 'Puroguramingu wa kantan desu',
      enPhrases: 'Programming is easy',
    ),
    PhrasesModel(
      sound: 'sounds/phrases/what_is_your_name.wav',
      jppharse: 'Namae wa nan desu ka',
      enPhrases: 'What is your name?',
    ),
    PhrasesModel(
      sound: 'sounds/phrases/where_are_you_going.wav',
      jppharse: 'Doko ni iku no',
      enPhrases: 'Where are you going?',
    ),
    PhrasesModel(
      sound: 'sounds/phrases/yes_im_coming.wav',
      jppharse: 'Hai, Watashi kitimasu',
      enPhrases: 'Yes, I am coming',
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFD6A99D),
      appBar: AppBar(
        title: const Text('Phrases'),
      ),
      body: ListView.builder(
          itemCount: allPhrases.length,
          itemBuilder: (context, num) {
            return PhrasesContainer(
              object: allPhrases[num],
            );
          }),
    );
  }
}
