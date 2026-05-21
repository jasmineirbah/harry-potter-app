import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../models/character_model.dart';

class DetailCharacterView extends StatelessWidget {

  const DetailCharacterView({super.key});

  @override
  Widget build(BuildContext context) {

    final CharacterModel character = Get.arguments;

    return Scaffold(
      appBar: AppBar(
        title: Text(character.fullName),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [

              Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    character.image,
                    width: double.infinity,
                    height: 500,
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              SizedBox(height: 20),

              Text(
                character.fullName,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),

              SizedBox(height: 10),

              Text("Nickname: ${character.nickname}"),
              Text("House: ${character.hogwartsHouse}"),
              Text("Actor: ${character.interpretedBy}"),
            ],
          ),
        ),
      ),
    );
  }
}