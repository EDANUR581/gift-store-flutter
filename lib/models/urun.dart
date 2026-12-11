class Urun {
  final int id;
  final String isim;
  final String slogan;
  final String aciklama;
  final String fiyat;
  final String resim;

  Urun({
    required this.id,
    required this.isim,
    required this.slogan,
    required this.aciklama,
    required this.fiyat,
    required this.resim,
  });

  factory Urun.fromJson(Map<String, dynamic> json) {
    return Urun(
      id: json['id'],
      isim: json['name'],
      slogan: json['tagline'],
      aciklama: json['description'],
      fiyat: json['price'],
      resim: json['image'],
    );
  }
  Map<String, dynamic> toJson() {
  return {
    'id': id,
    'name': isim,
    'tagline': slogan,
    'description': aciklama,
    'price': fiyat,
    'image': resim,
  };
}
}