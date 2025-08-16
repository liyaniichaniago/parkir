class Riwayatfull {
  late final String lamaparkir;
  late final String nama;
  late final String plat;
  late final String lokasi;
  late final String nometel;
  late final String tanggal;
  late final DateTime time; // Perubahan tipe data menjadi DateTime

  Riwayatfull({
    required this.lamaparkir,
    required this.nama,
    required this.plat,
    required this.lokasi,
    required this.nometel,
    required this.tanggal,
    required this.time,
  });

  Map<String, dynamic> toJson() => {
        'lamaparkir': lamaparkir,
        'nama': nama,
        'plat': plat,
        'lokasi': lokasi,
        'nometel': nometel,
        'tanggal': tanggal,
        'time': time, // Menambahkan field time ke dalam map JSON
      };

  static Riwayatfull fromJson(Map<String, dynamic> json) => Riwayatfull(
        lamaparkir: json['lamaparkir'] ?? '',
        nama: json['nama'] ?? '',
        plat: json['plat'] ?? '',
        lokasi: json['lokasi'] ?? '',
        nometel: json['nometel'] ?? '',
        tanggal: json['tanggal'] ?? '',
        time: json['time'] != null ? json['time'].toDate() : DateTime.now(),
      );
}
