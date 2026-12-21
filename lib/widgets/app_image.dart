import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Image.asset dengan tampilan cadangan jika file gambar tidak ditemukan.
class AppImage extends StatelessWidget {
  final String path;
  final BoxFit fit;
  const AppImage(this.path, {super.key, this.fit = BoxFit.cover});

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      path,
      fit: fit,
      width: double.infinity,
      height: double.infinity,
      errorBuilder: (context, error, stackTrace) => Container(
        color: AppColors.brownLight,
        child: const Icon(Icons.image_not_supported_outlined, color: Colors.white),
      ),
    );
  }
}
