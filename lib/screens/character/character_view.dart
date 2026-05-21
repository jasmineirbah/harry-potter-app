import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../models/character_model.dart';
import '../../services/api_service.dart';
import '../../services/auth_service.dart';

class CharacterView extends StatelessWidget {

  const CharacterView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        title: Text('Character'),

        actions: [

          IconButton(
            onPressed: () {
              Get.toNamed('/spells');
            },
            icon: Icon(Icons.auto_fix_high),
          ),

          IconButton(
            onPressed: () async {

              await AuthService.logout();

              Get.snackbar(
                'Success',
                'Logout berhasil',

                backgroundColor: Colors.green,
                colorText: Colors.white,
              );

              Get.offAllNamed('/login');
            },
            icon: Icon(Icons.logout),
          ),
        ],
      ),

      body: FutureBuilder<List<CharacterModel>>(
        future: ApiService.getCharacters(),
        builder: (context, snapshot) {

          if (!snapshot.hasData) {
            return Center(
              child: CircularProgressIndicator(),
            );
          }

          final data = snapshot.data!;

          return ListView.builder(
            itemCount: data.length,
            itemBuilder: (context, index) {

              final character = data[index];

              return ListTile(
                leading: Image.network(
                  character.image,
                  width: 50,
                ),

                title: Text(character.fullName),

                subtitle: Text(character.nickname),

                onTap: () {
                  Get.toNamed(
                    '/detail-character',
                    arguments: character,
                  );
                },
              );
            },
          );
        },
      ),

      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(
          left: 16,
          right: 16,
          bottom: 60,
        ),
        child: SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () {
              Get.toNamed('/spells');
            },

            child: Text('Spells'),
          ),
        ),
      ),
    );
  }
}