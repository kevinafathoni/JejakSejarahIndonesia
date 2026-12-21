class Peninggalan {
  final String name;
  final String category; // Candi, Prasasti, Artefak, Keraton, Benteng, Situs
  final String type; // contoh: Candi Buddha, Prasasti Sriwijaya
  final String city;
  final String province;
  final String location; // alamat / tempat disimpan
  final String kingdom;
  final String period;
  final int year; // perkiraan tahun Masehi (negatif = SM), untuk mengurutkan
  final String description;
  final String fact;
  final String imageAsset; // foto sampul (tampil di beranda)
  final List<String> imageAssets; // semua foto (slide di halaman detail)

  const Peninggalan({
    required this.name,
    required this.category,
    required this.type,
    required this.city,
    required this.province,
    required this.location,
    required this.kingdom,
    required this.period,
    required this.year,
    required this.description,
    required this.fact,
    required this.imageAsset,
    required this.imageAssets,
  });

  String get cityProvince => '$city, $province';
}
