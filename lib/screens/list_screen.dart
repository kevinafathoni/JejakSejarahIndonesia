import 'package:flutter/material.dart';

import '../models/peninggalan.dart';
import '../widgets/item_card.dart';

/// Dipakai untuk halaman jenis (contoh: Candi) dan halaman daerah (contoh: Jawa Tengah).
class ListScreen extends StatefulWidget {
  final String title;
  final String subtitle;
  final List<Peninggalan> items;

  const ListScreen({
    super.key,
    required this.title,
    required this.subtitle,
    required this.items,
  });

  @override
  State<ListScreen> createState() => _ListScreenState();
}

class _ListScreenState extends State<ListScreen> {
  String _sort = 'az';

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final items = [...widget.items];
    if (_sort == 'az') {
      items.sort((a, b) => a.name.compareTo(b.name));
    } else if (_sort == 'tua') {
      items.sort((a, b) => a.year.compareTo(b.year));
    } else {
      items.sort((a, b) => b.year.compareTo(a.year));
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.sort),
            tooltip: 'Urutkan',
            onSelected: (value) => setState(() => _sort = value),
            itemBuilder: (context) => const [
              PopupMenuItem(value: 'az', child: Text('Nama A-Z')),
              PopupMenuItem(value: 'tua', child: Text('Paling tua dulu')),
              PopupMenuItem(value: 'muda', child: Text('Paling muda dulu')),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                '${widget.subtitle}  ·  ${items.length} peninggalan',
                style: TextStyle(color: cs.secondary, fontSize: 13),
              ),
            ),
          ),
          Expanded(
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.78,
              ),
              padding: const EdgeInsets.fromLTRB(8, 0, 8, 16),
              itemCount: items.length,
              itemBuilder: (context, index) =>
                  ItemCard(peninggalan: items[index]),
            ),
          ),
        ],
      ),
    );
  }
}
