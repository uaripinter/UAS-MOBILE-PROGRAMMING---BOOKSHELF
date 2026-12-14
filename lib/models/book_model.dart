class Book {
  final String id;
  final String title;
  final String author;
  final String year;
  final String category;
  final String description;

  Book({
    required this.id,
    required this.title,
    required this.author,
    required this.year,
    required this.category,
    this.description = '',
  });

  factory Book.fromJson(Map<String, dynamic> json) {
    String pick(List<String> keys, {String fallback = ''}) {
      for (final k in keys) {
        final val = json[k];
        if (val != null && val.toString().trim().isNotEmpty) {
          final str = val.toString().trim();
          if (!str.startsWith('Invalid faker method')) {
            return str;
          }
        }
      }
      return fallback;
    }

    return Book(
      id: (json['id'] ?? '').toString().trim(),
      title: pick(['title', 'judul']),
      author: pick(['author', 'penulis']),
      year: pick(['year', 'tahun']),
      category: pick(['category', 'kategori'], fallback: 'Umum'),
      description: pick(['description', 'deskripsi']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'author': author,
      'year': year,
      'category': category,
      'description': description,
    };
  }
}

class ReadHistoryItem {
  final Book book;
  final DateTime readAt;

  ReadHistoryItem({
    required this.book,
    required this.readAt,
  });
}