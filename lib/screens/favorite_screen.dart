import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/peninggalan_data.dart';
import '../providers/favorite_provider.dart';
import '../widgets/item_row.dart';

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});

  Future<void> _hapusSemua(BuildContext context) async {
    final provider = context.read<FavoriteProvider>();
    final yakin = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Hapus semua favorit?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
    if (yakin == true) await provider.removeAll();
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final favorites = context.watch<FavoriteProvider>();
    final items =
        peninggalanList.where((p) => favorites.isFavorite(p.name)).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Favorit Saya'),
        actions: [
          if (items.isNotEmpty)
            IconButton(
              tooltip: 'Hapus semua',
              icon: const Icon(Icons.delete_outline),
              onPressed: () => _hapusSemua(context),
            ),
        ],
      ),
      body: items.isEmpty
          ? Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.favorite_border, size: 56, color: cs.secondary),
                  const SizedBox(height: 8),
                  Text(
                    'Belum ada favorit.\nKetuk ikon hati pada peninggalan.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: cs.secondary),
                  ),
                ],
              ),
            )
          : ListView.builder(
              itemCount: items.length,
              itemBuilder: (context, index) =>
                  ItemRow(peninggalan: items[index]),
            ),
    );
  }
}
