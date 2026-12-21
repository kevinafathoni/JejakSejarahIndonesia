import 'package:flutter/material.dart';

import '../models/peninggalan.dart';
import '../screens/detail_screen.dart';
import '../theme/app_theme.dart';
import 'app_image.dart';
import 'fav_button.dart';

/// Kartu untuk GridView. Di sini hanya satu gambar (sampul) yang tampil.
class ItemCard extends StatelessWidget {
  final Peninggalan peninggalan;

  const ItemCard({super.key, required this.peninggalan});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Card(
      color: cs.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      margin: const EdgeInsets.all(4),
      elevation: 1.5,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        // Routing ke DetailScreen (materi 20)
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => DetailScreen(peninggalan: peninggalan),
            ),
          );
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Stack(
                fit: StackFit.expand,
                children: [
                  AppImage(peninggalan.imageAsset),
                  Positioned(
                    top: 8,
                    right: 8,
                    child: FavButton(name: peninggalan.name),
                  ),
                  Positioned(
                    left: 8,
                    bottom: 8,
                    child: Container(
                      padding:
                          const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: AppColors.brownDark.withAlpha(220),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        peninggalan.category,
                        style: const TextStyle(color: Colors.white, fontSize: 11),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
              child: Text(
                peninggalan.name,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 2, 12, 10),
              child: Row(
                children: [
                  Icon(Icons.place, size: 14, color: cs.secondary),
                  const SizedBox(width: 2),
                  Expanded(
                    child: Text(
                      peninggalan.city,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 12, color: cs.secondary),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
