import 'package:flutter/material.dart';

import '../data/peninggalan_data.dart';
import '../screens/list_screen.dart';

/// Chip daerah/provinsi di beranda.
class DaerahChip extends StatelessWidget {
  final String province;
  const DaerahChip({super.key, required this.province});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final items = peninggalanByProvince(province);
    return Material(
      color: cs.surface,
      shape: StadiumBorder(side: BorderSide(color: cs.secondary.withAlpha(90))),
      child: InkWell(
        customBorder: const StadiumBorder(),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => ListScreen(
                title: province,
                subtitle: 'Peninggalan sejarah di $province',
                items: items,
              ),
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Row(
            children: [
              Icon(Icons.place, size: 16, color: cs.secondary),
              const SizedBox(width: 4),
              Text(province, style: const TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(width: 6),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 1),
                decoration: BoxDecoration(
                  color: cs.secondary.withAlpha(40),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  '${items.length}',
                  style: TextStyle(fontSize: 11, color: cs.primary),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
