class SiswaModel {
  final int id;
  final String nis;
  final String nama;
  final String tplahir;
  final String tglahir;
  final String kelamin;
  final String agama;
  final String alamat;

  SiswaModel({
    required this.id,
    required this.nis,
    required this.nama,
    required this.tplahir,
    required this.tglahir,
    required this.kelamin,
    required this.agama,
    required this.alamat,
  });

  factory SiswaModel.fromJson(Map<String, dynamic> json) {
  return SiswaModel(
    id: int.tryParse(json['id']?.toString() ?? '0') ?? 0,
    nis: json['nis']?.toString() ?? '',
    nama: json['nama']?.toString() ?? '',
    tplahir: json['tplahir']?.toString() ?? '',
    tglahir: json['tglahir']?.toString() ?? '',
    kelamin: json['kelamin']?.toString() ?? '',
    agama: json['agama']?.toString() ?? '',
    alamat: json['alamat']?.toString() ?? '',
  );
}

  static List<SiswaModel> fromJsonList(List list) {
    return list.map((e) => SiswaModel.fromJson(e)).toList();
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'nis': nis,
        'nama': nama,
        'tplahir': tplahir,
        'tglahir': tglahir,
        'kelamin': kelamin,
        'agama': agama,
        'alamat': alamat,
      };
}