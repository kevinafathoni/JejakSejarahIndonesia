import 'package:flutter/material.dart';

import '../models/peninggalan.dart';
import '../screens/detail_screen.dart';
import 'app_image.dart';
import 'fav_button.dart';

/// Baris untuk ListView (hasil pencarian dan daftar favorit).
class ItemRow extends StatelessWidget {
  final Peninggalan peninggalan;
  const ItemRow({super.key, required this.peninggalan});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Card(
      color: cs.surface,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => DetailScreen(peninggalan: peninggalan),
            ),
          );
        },
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              width: 100,
              height: 100,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: AppImage(peninggalan.imageAsset),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      peninggalan.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      peninggalan.cityProvince,
                      style: TextStyle(fontSize: 12, color: cs.secondary),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '${peninggalan.type} · ${peninggalan.period}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 11,
                        color: cs.onSurface.withAlpha(150),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8),
              child: FavButton(name: peninggalan.name),
            ),
          ],
        ),
      ),
    );
  }
}
