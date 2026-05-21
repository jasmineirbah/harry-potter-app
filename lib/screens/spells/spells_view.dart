import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../models/spell_model.dart';
import '../../services/api_service.dart';
import '../../services/hive_service.dart';

class SpellsView extends StatefulWidget {
  const SpellsView({super.key});

  @override
  State<SpellsView> createState() => _SpellsViewState();
}

class _SpellsViewState extends State<SpellsView> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        title: Text('Spells'),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Get.toNamed('/favorite');
        },

        backgroundColor: Colors.purple.shade100,

        child: Icon(
          Icons.favorite,
          color: Colors.red,
        ),
      ),

      body: FutureBuilder<List<SpellModel>>(
        future: ApiService.getSpells(),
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

              final spell = data[index];

              bool isFav =
              HiveService.isFavorite(spell.spell);

              return ListTile(
                title: Text(spell.spell),
                subtitle: Text(spell.use),

                trailing: IconButton(
                  onPressed: () {

                    if (isFav) {

                      HiveService.removeFavorite(
                        spell.spell,
                      );

                      Get.snackbar(
                        'Removed',
                        '${spell.spell} removed from favorite',

                        backgroundColor: Colors.red,
                        colorText: Colors.white,
                      );

                    } else {

                      HiveService.addFavorite(
                        spell.spell,
                      );

                      Get.snackbar(
                        'Success',
                        '${spell.spell} added to favorite',

                        backgroundColor: Colors.green,
                        colorText: Colors.white,
                      );
                    }

                    setState(() {});
                  },

                  icon: Icon(
                    isFav
                        ? Icons.favorite
                        : Icons.favorite,

                    color: isFav
                        ? Colors.red
                        : Colors.grey,
                  ),
                ),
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
              Get.back();
            },

            child: Text('Characters'),
          ),
        ),
      ),
    );
  }
}