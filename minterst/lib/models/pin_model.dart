class PinModel {
  final int id;
  final String imageUrl;
  final String title;
  
  // Field tambahan agar PinCard tidak error
  final String author;
  final String authorImage;
  final int likes;

  PinModel({
    required this.id,
    required this.imageUrl,
    required this.title,
    required this.author,
    required this.authorImage,
    required this.likes,
  });

  factory PinModel.fromJson(Map<String, dynamic> json) {
    return PinModel(
      id: json['id'],
      // Ambil gambar ukuran besar
      imageUrl: json['src']['large'] ?? 'https://via.placeholder.com/300',
      
      // Jika 'alt' kosong, pakai nama fotografer sebagai judul
      title: (json['alt'] == null || json['alt'] == "") 
          ? "Beautiful Photo" 
          : json['alt'],
      
      // Ambil nama fotografer
      author: json['photographer'] ?? 'Unknown',
      
      // TRIK: Karena Pexels tidak kasih foto profil, kita pakai layanan avatar generator
      // yang membuat gambar inisial berdasarkan nama fotografer.
      authorImage: 'https://ui-avatars.com/api/?name=${json['photographer']}&background=random&color=fff',
      
      // TRIK: Pexels API gratis tidak kasih jumlah likes, jadi kita buat angka random 
      // agar tampilan UI tetap bagus (contoh: id dibagi 100)
      likes: (json['id'] % 500) + 10, 
    );
  }
}