import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/favorite_provider.dart';
import '../theme/app_theme.dart';

/// Tombol hati bulat di atas gambar.
class FavButton extends StatelessWidget {
  final String name;
  const FavButton({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    // select: hanya rebuild jika status favorit item ini yang berubah
    final isFav =
        context.select<FavoriteProvider, bool>((p) => p.isFavorite(name));
    return Material(
      color: Colors.white.withAlpha(230),
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: () => context.read<FavoriteProvider>().toggle(name),
        child: Padding(
          padding: const EdgeInsets.all(7),
          child: Icon(
            isFav ? Icons.favorite : Icons.favorite_border,
            size: 20,
            color: isFav ? Colors.red : AppColors.brownDark,
          ),
        ),
      ),
    );
  }
}
