import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/book_controller.dart';
import '../models/book_model.dart';
import 'form_view.dart';

class DetailView extends StatelessWidget {
  final Book book;
  const DetailView({super.key, required this.book});

  Color _categoryColor(String category) {
    switch (category.toLowerCase().trim()) {
      case 'teknologi':
        return Colors.blue;
      case 'novel':
        return Colors.purple;
      case 'sejarah':
        return Colors.amber.shade800;
      case 'sains':
        return Colors.teal;
      default:
        return const Color(0xFF3F51B5);
    }
  }

  IconData _categoryIcon(String category) {
    switch (category.toLowerCase().trim()) {
      case 'teknologi':
        return Icons.computer_rounded;
      case 'novel':
        return Icons.auto_stories_rounded;
      case 'sejarah':
        return Icons.account_balance_rounded;
      case 'sains':
        return Icons.science_rounded;
      default:
        return Icons.menu_book_rounded;
    }
  }

  String _formatLabel(String text) {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return '-';
    return trimmed[0].toUpperCase() + trimmed.substring(1);
  }

  Widget _metaTile({
    required IconData icon,
    required String label,
    required String value,
    required Color accent,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFF7F8FC),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: accent.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(11),
            ),
            child: Icon(icon, size: 21, color: accent),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: Colors.grey.shade600,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 15.5,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF1E2433),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final BookController bookController = Get.find<BookController>();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      bookController.recordReadHistory(book);
    });

    final Color accent = _categoryColor(book.category);
    final String categoryLabel =
    book.category.trim().isEmpty ? 'Umum' : _formatLabel(book.category);

    return Scaffold(
      backgroundColor: const Color(0xFFF3F5FA),
      appBar: AppBar(
        elevation: 0,
        toolbarHeight: 68,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF1E2A78), Color(0xFF3F51B5), Color(0xFF5C6BC0)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        title: const Text(
          'Detail Buku',
          style: TextStyle(fontWeight: FontWeight.w700, fontSize: 20),
        ),
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 700),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF1E2433).withValues(alpha: 0.06),
                            blurRadius: 14,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            height: 8,
                            decoration: BoxDecoration(
                              color: accent,
                              borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(20),
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(20),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Container(
                                      width: 48,
                                      height: 48,
                                      decoration: BoxDecoration(
                                        color: accent.withValues(alpha: 0.12),
                                        borderRadius: BorderRadius.circular(13),
                                      ),
                                      child: Icon(
                                        _categoryIcon(book.category),
                                        color: accent,
                                        size: 25,
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 12,
                                        vertical: 5,
                                      ),
                                      decoration: BoxDecoration(
                                        color: accent.withValues(alpha: 0.12),
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: Text(
                                        categoryLabel,
                                        style: TextStyle(
                                          fontSize: 12.5,
                                          fontWeight: FontWeight.w700,
                                          color: accent,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 18),
                                Text(
                                  _formatLabel(book.title),
                                  style: const TextStyle(
                                    fontSize: 23,
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xFF1E2433),
                                    height: 1.25,
                                  ),
                                ),
                                const SizedBox(height: 20),
                                _metaTile(
                                  icon: Icons.person_outline_rounded,
                                  label: 'Penulis',
                                  value: _formatLabel(book.author),
                                  accent: accent,
                                ),
                                const SizedBox(height: 12),
                                _metaTile(
                                  icon: Icons.calendar_today_rounded,
                                  label: 'Tahun Terbit',
                                  value: book.year.trim().isEmpty ? '-' : book.year.trim(),
                                  accent: accent,
                                ),
                                const SizedBox(height: 16),
                                const Text(
                                  'Deskripsi Buku',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xFF1E2433),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.all(14),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFF7F8FC),
                                    borderRadius: BorderRadius.circular(14),
                                    border: Border.all(color: Colors.grey.shade200),
                                  ),
                                  child: Text(
                                    book.description.trim().isEmpty
                                        ? 'Belum ada deskripsi untuk buku ini.'
                                        : book.description.trim(),
                                    style: TextStyle(
                                      fontSize: 14,
                                      height: 1.5,
                                      color: Colors.grey.shade800,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: SizedBox(
                        height: 50,
                        child: OutlinedButton.icon(
                          style: OutlinedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: const Color(0xFF3F51B5),
                            side: const BorderSide(color: Color(0xFF3F51B5), width: 1.4),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          onPressed: () => Get.to(() => FormView(book: book)),
                          icon: const Icon(Icons.edit_rounded, size: 19),
                          label: const Text(
                            'Edit Buku',
                            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: SizedBox(
                        height: 50,
                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red.shade600,
                            foregroundColor: Colors.white,
                            elevation: 2,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          onPressed: () {
                            Get.defaultDialog(
                              title: 'Hapus Buku',
                              middleText:
                              'Apakah kamu yakin ingin menghapus "${_formatLabel(book.title)}"?',
                              textConfirm: 'Ya, Hapus',
                              textCancel: 'Batal',
                              confirmTextColor: Colors.white,
                              buttonColor: Colors.red.shade600,
                              onConfirm: () {
                                Get.back();
                                bookController.deleteBook(book.id);
                              },
                            );
                          },
                          icon: const Icon(Icons.delete_rounded, size: 19),
                          label: const Text(
                            'Hapus',
                            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
              ],
            ),
          ),
        ),
      ),
    );
  }
}