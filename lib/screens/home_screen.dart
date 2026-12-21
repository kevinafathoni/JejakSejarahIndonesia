import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/peninggalan_data.dart';
import '../models/peninggalan.dart';
import '../providers/auth_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/app_image.dart';
import '../widgets/daerah_chip.dart';
import '../widgets/kategori_card.dart';
import '../widgets/section_title.dart';
import 'detail_screen.dart';

class HomeScreen extends StatelessWidget {
  // Dipanggil saat kolom pencarian di beranda diketuk (pindah ke tab Cari)
  final VoidCallback? onSearchTap;

  const HomeScreen({super.key, this.onSearchTap});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final auth = context.watch<AuthProvider>();
    final namaDepan = auth.fullName.trim().isEmpty
        ? 'Penjelajah'
        : auth.fullName.trim().split(' ').first;

    // Pilihan hari ini: berganti tiap hari
    final now = DateTime.now();
    final pilihan = peninggalanList[
        now.difference(DateTime(now.year)).inDays % peninggalanList.length];
    final provinces = provinceList;

    return Scaffold(
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          // ---------- Header ----------
          Container(
            padding: EdgeInsets.fromLTRB(
              20,
              MediaQuery.of(context).padding.top + 20,
              20,
              28,
            ),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [AppColors.brownDark, AppColors.brown],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(32)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Halo, $namaDepan',
                  style: TextStyle(color: Colors.white.withAlpha(220)),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Jejak Sejarah\nIndonesia',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    height: 1.15,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 18),
                InkWell(
                  onTap: onSearchTap,
                  borderRadius: BorderRadius.circular(14),
                  child: Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: cs.surface,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.search, color: cs.secondary),
                        const SizedBox(width: 10),
                        Text(
                          'Cari candi, prasasti, kota ...',
                          style: TextStyle(color: cs.secondary),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          // ---------- Berdasarkan jenis ----------
          const SectionTitle(
            title: 'Jelajah Berdasarkan Jenis',
            subtitle: 'Ketuk untuk melihat semua peninggalannya',
          ),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 16),
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 1.25,
            children: [
              for (final k in kategoriList) KategoriCard(kategori: k),
            ],
          ),

          // ---------- Berdasarkan daerah ----------
          const SectionTitle(
            title: 'Jelajah Berdasarkan Daerah',
            subtitle: 'Geser ke samping untuk melihat daerah lainnya',
          ),
          SizedBox(
            height: 46,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: provinces.length,
              separatorBuilder: (context, index) => const SizedBox(width: 8),
              itemBuilder: (context, index) =>
                  DaerahChip(province: provinces[index]),
            ),
          ),

          // ---------- Pilihan hari ini ----------
          const SectionTitle(
            title: 'Pilihan Hari Ini',
            subtitle: 'Berganti setiap hari',
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 28),
            child: _FeaturedCard(peninggalan: pilihan),
          ),
        ],
      ),
    );
  }
}

class _FeaturedCard extends StatelessWidget {
  final Peninggalan peninggalan;
  const _FeaturedCard({required this.peninggalan});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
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
        child: SizedBox(
          height: 200,
          child: Stack(
            fit: StackFit.expand,
            children: [
              AppImage(peninggalan.imageAsset),
              DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.transparent, Colors.black.withAlpha(170)],
                  ),
                ),
              ),
              Positioned(
                left: 16,
                right: 16,
                bottom: 14,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      peninggalan.name,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 19,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${peninggalan.cityProvince} · ${peninggalan.period}',
                      style: TextStyle(
                        color: Colors.white.withAlpha(220),
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
