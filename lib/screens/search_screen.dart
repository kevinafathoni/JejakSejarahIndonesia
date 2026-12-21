import 'package:flutter/material.dart';

import '../data/peninggalan_data.dart';
import '../models/peninggalan.dart';
import '../widgets/item_row.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  List<Peninggalan> _filtered = peninggalanList;
  String _searchQuery = '';
  String _category = 'Semua';
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  // Menyaring berdasarkan kata kunci dan jenis peninggalan
  void _applyFilter() {
    final q = _searchQuery.toLowerCase().trim();
    setState(() {
      _filtered = peninggalanList.where((p) {
        final matchCategory = _category == 'Semua' || p.category == _category;
        final matchQuery = q.isEmpty ||
            [p.name, p.city, p.province, p.kingdom, p.period, p.type]
                .any((s) => s.toLowerCase().contains(q));
        return matchCategory && matchQuery;
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final filters = ['Semua', ...kategoriList.map((k) => k.name)];

    return Scaffold(
      appBar: AppBar(title: const Text('Pencarian Peninggalan')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: TextField(
              controller: _searchController,
              autofocus: false,
              onChanged: (value) {
                _searchQuery = value;
                _applyFilter();
              },
              decoration: InputDecoration(
                hintText: 'Nama, kota, provinsi, atau kerajaan',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchQuery.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                          _searchQuery = '';
                          _applyFilter();
                        },
                      )
                    : null,
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              ),
            ),
          ),
          SizedBox(
            height: 44,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: filters.length,
              separatorBuilder: (context, index) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final f = filters[index];
                final selected = _category == f;
                return ChoiceChip(
                  label: Text(f),
                  selected: selected,
                  showCheckmark: false,
                  selectedColor: cs.primary,
                  labelStyle: TextStyle(
                    color: selected ? cs.onPrimary : cs.onSurface,
                  ),
                  onSelected: (_) {
                    _category = f;
                    _applyFilter();
                  },
                );
              },
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: _filtered.isEmpty
                ? Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.search_off, size: 56, color: cs.secondary),
                        const SizedBox(height: 8),
                        Text(
                          'Tidak ada peninggalan yang cocok',
                          style: TextStyle(color: cs.secondary),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    itemCount: _filtered.length,
                    itemBuilder: (context, index) =>
                        ItemRow(peninggalan: _filtered[index]),
                  ),
          ),
        ],
      ),
    );
  }
}
