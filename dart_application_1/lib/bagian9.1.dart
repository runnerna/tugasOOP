class CategoryManager {
  final List<String> _categories = ['Makanan', 'Transportasi', 'Tagihan'];

  /// Menambahkan kategori baru
  void addCategory(String category) {
    if (category.trim().isEmpty) {
      print('❌ Nama kategori tidak boleh kosong');
      return;
    }

    if (_categories.contains(category)) {
      print('⚠️ Kategori "$category" sudah ada');
      return;
    }

    _categories.add(category);
    print('✅ Kategori "$category" berhasil ditambahkan');
  }

  /// Menghapus kategori
  void removeCategory(String category) {
    if (!_categories.contains(category)) {
      print('❌ Kategori "$category" tidak ditemukan');
      return;
    }

    _categories.remove(category);
    print('🗑️ Kategori "$category" berhasil dihapus');
  }

  /// Mendapatkan semua kategori (read-only)
  List<String> get allCategories => List.unmodifiable(_categories);
}

void main() {
  var cm = CategoryManager();

  print('Kategori awal: ${cm.allCategories}\n');

  cm.addCategory('Hiburan');
  cm.addCategory('Makanan'); // duplikat
  cm.addCategory('');        // kosong

  print('\nKategori setelah penambahan: ${cm.allCategories}\n');

  cm.removeCategory('Transportasi');
  cm.removeCategory('Olahraga'); // tidak ada

  print('\nKategori akhir: ${cm.allCategories}');
}
