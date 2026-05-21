import 'package:flutter/material.dart';
import '../../services/notification_service.dart';
import '../../services/hive_service.dart';

class FavoriteSpellView extends StatefulWidget {
  const FavoriteSpellView({super.key});

  @override
  State<FavoriteSpellView> createState() =>
      _FavoriteSpellViewState();
}

class _FavoriteSpellViewState
    extends State<FavoriteSpellView> {

  @override
  Widget build(BuildContext context) {

    final data = HiveService.getFavorites();

    return Scaffold(
      appBar: AppBar(
        title: Text('Favorite Spell'),
      ),

      body: ListView.builder(
        itemCount: data.length,
        itemBuilder: (context, index) {

          final spell = data[index];

          return ListTile(
            title: Text(spell),

            trailing: IconButton(
              onPressed: () async {
                HiveService.removeFavorite(spell);

                await NotificationService.showNotification(
                  'Delete notification',
                  '$spell deleted from favorite',
                );

                setState(() {});
              },
              icon: Icon(
                Icons.delete,
                color: Colors.red,
              ),
            ),
          );
        },
      ),
    );
  }
}