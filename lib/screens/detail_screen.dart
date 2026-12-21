import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/peninggalan_data.dart';
import '../models/peninggalan.dart';
import '../providers/favorite_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/image_slider.dart';
import '../widgets/item_card.dart';

class DetailScreen extends StatelessWidget {
  final Peninggalan peninggalan;

  const DetailScreen({super.key, required this.peninggalan});

  Widget _infoRow(IconData icon, Color color, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color),
          const SizedBox(width: 8),
          SizedBox(
            width: 80,
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(child: Text(': $value')),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    // watch: membaca sekaligus mendengarkan perubahan favorit
    final isFav =
        context.watch<FavoriteProvider>().isFavorite(peninggalan.name);
    final related = peninggalanByProvince(peninggalan.province)
        .where((p) => p.name != peninggalan.name)
        .toList();

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Slide gambar + tombol back kustom
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    bottom: Radius.circular(28),
                  ),
                  child: ImageSlider(
                    images: peninggalan.imageAssets,
                    height: 320,
                    onTap: (i) =>
                        showImageDialog(context, peninggalan.imageAssets[i]),
                  ),
                ),
                Positioned(
                  top: MediaQuery.of(context).padding.top + 8,
                  left: 16,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white.withAlpha(215),
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(
                        Icons.arrow_back,
                        color: AppColors.brownDark,
                      ),
                    ),
                  ),
                ),
              ],
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 16),

                  // Info atas
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          peninggalan.name,
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: () {
                          // read: memanggil fungsi tanpa mendengarkan
                          context
                              .read<FavoriteProvider>()
                              .toggle(peninggalan.name);
                        },
                        icon: Icon(
                          isFav ? Icons.favorite : Icons.favorite_border,
                          color: isFav ? Colors.red : null,
                        ),
                      ),
                    ],
                  ),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: cs.primary,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      peninggalan.type,
                      style: TextStyle(color: cs.onPrimary, fontSize: 12),
                    ),
                  ),

                  // Info tengah
                  const SizedBox(height: 16),
                  _infoRow(Icons.place, Colors.red, 'Kota',
                      peninggalan.cityProvince),
                  _infoRow(Icons.account_balance, AppColors.brown, 'Kerajaan',
                      peninggalan.kingdom),
                  _infoRow(Icons.schedule, AppColors.gold, 'Periode',
                      peninggalan.period),
                  _infoRow(Icons.map_outlined, Colors.blue, 'Lokasi',
                      peninggalan.location),

                  // Pemisah
                  const SizedBox(height: 12),
                  Divider(color: cs.secondary.withAlpha(90)),
                  const SizedBox(height: 12),

                  // Info bawah
                  const Text(
                    'Deskripsi',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    peninggalan.description,
                    textAlign: TextAlign.justify,
                    style: const TextStyle(height: 1.5),
                  ),

                  // Tahukah kamu
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: AppColors.gold.withAlpha(45),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.gold.withAlpha(120)),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.lightbulb_outline, color: cs.primary),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Tahukah kamu?',
                                style: TextStyle(
                                  fontWeight: FontWeight.w800,
                                  color: cs.primary,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                peninggalan.fact,
                                style: const TextStyle(height: 1.4),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Galeri
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Divider(color: cs.secondary.withAlpha(90)),
                  const Text(
                    'Galeri',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    height: 124,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: peninggalan.imageAssets.length,
                      itemBuilder: (context, index) {
                        final path = peninggalan.imageAssets[index];
                        return Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: GestureDetector(
                            onTap: () => showImageDialog(context, path),
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: cs.secondary.withAlpha(120),
                                  width: 2,
                                ),
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: Image.asset(
                                  path,
                                  width: 120,
                                  height: 120,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) =>
                                      const SizedBox(
                                    width: 120,
                                    height: 120,
                                    child: Icon(Icons.error),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Tap untuk memperbesar',
                    style: TextStyle(
                      fontSize: 12,
                      color: cs.onSurface.withAlpha(150),
                    ),
                  ),
                ],
              ),
            ),

            // Peninggalan lain di provinsi yang sama
            if (related.isNotEmpty)
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Peninggalan lain di ${peninggalan.province}',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      height: 230,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: related.length,
                        itemBuilder: (context, index) => SizedBox(
                          width: 165,
                          child: ItemCard(peninggalan: related[index]),
                        ),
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
