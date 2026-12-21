import 'package:flutter/material.dart';

import '../data/peninggalan_data.dart';
import '../models/kategori.dart';
import '../screens/list_screen.dart';
import '../theme/app_theme.dart';
import 'app_image.dart';

/// Kotak jenis peninggalan di beranda (Candi, Prasasti, dst.).
class KategoriCard extends StatelessWidget {
  final Kategori kategori;
  const KategoriCard({super.key, required this.kategori});

  @override
  Widget build(BuildContext context) {
    final items = peninggalanByCategory(kategori.name);
    return Card(
      margin: EdgeInsets.zero,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => ListScreen(
                title: kategori.name,
                subtitle: kategori.description,
                items: items,
              ),
            ),
          );
        },
        child: Stack(
          fit: StackFit.expand,
          children: [
            if (items.isNotEmpty) AppImage(items.first.imageAsset),
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    AppColors.brownDark.withAlpha(235),
                  ],
                ),
              ),
            ),
            Positioned(
              left: 12,
              right: 12,
              bottom: 10,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(kategori.icon, color: Colors.white, size: 22),
                  const SizedBox(height: 2),
                  Text(
                    kategori.name,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  Text(
                    '${items.length} peninggalan',
                    style: TextStyle(
                      color: Colors.white.withAlpha(210),
                      fontSize: 12,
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
