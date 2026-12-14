import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import '../models/book_model.dart';

class BookController extends GetxController {
  // Ganti dengan URL endpoint /books pada MockAPI kamu
  static const String baseUrl = 'https://6af718ffe844c7ff741c01b3.mockapi.io/books';

  final RxList<Book> bookList = <Book>[].obs;
  final RxList<Book> filteredBookList = <Book>[].obs;
  final RxList<ReadHistoryItem> readHistory = <ReadHistoryItem>[].obs;
  final RxBool isLoading = false.obs;
  final RxString _lastQuery = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchBooks();
  }

  void _showMessage(String title, String message, {bool isError = false}) {
    Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: isError ? Colors.red.shade600 : const Color(0xFF283593),
      colorText: Colors.white,
      margin: const EdgeInsets.all(12),
    );
  }

  Future<void> fetchBooks() async {
    try {
      isLoading.value = true;
      final response = await http.get(Uri.parse(baseUrl));

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body);
        if (decoded is List) {
          final items = decoded
              .where((e) => e is Map)
              .map((e) => Book.fromJson(Map<String, dynamic>.from(e as Map)))
              .toList();
          bookList.assignAll(items);
          searchBooks(_lastQuery.value);
        }
      } else {
        _showMessage(
          'Gagal Memuat',
          'Server merespons dengan kode ${response.statusCode}.',
          isError: true,
        );
      }
    } catch (e) {
      _showMessage(
        'Kesalahan Jaringan',
        'Tidak dapat mengambil data dari server.',
        isError: true,
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> addBook(
      String title,
      String author,
      String year,
      String category,
      String description,
      ) async {
    try {
      isLoading.value = true;
      final newBook = Book(
        id: '',
        title: title.trim(),
        author: author.trim(),
        year: year.trim(),
        category: category.trim(),
        description: description.trim(),
      );

      final response = await http.post(
        Uri.parse(baseUrl),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(newBook.toJson()),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        await fetchBooks();
        Get.back();
        _showMessage('Berhasil', 'Buku baru berhasil ditambahkan.');
      } else {
        _showMessage(
          'Gagal Menambah',
          'Kode status: ${response.statusCode}.',
          isError: true,
        );
      }
    } catch (e) {
      _showMessage(
        'Kesalahan Jaringan',
        'Gagal mengirim data buku baru.',
        isError: true,
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> updateBook(
      String id,
      String title,
      String author,
      String year,
      String category,
      String description,
      ) async {
    try {
      isLoading.value = true;
      final updatedBook = Book(
        id: id,
        title: title.trim(),
        author: author.trim(),
        year: year.trim(),
        category: category.trim(),
        description: description.trim(),
      );

      final response = await http.put(
        Uri.parse('$baseUrl/$id'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(updatedBook.toJson()),
      );

      if (response.statusCode == 200) {
        await fetchBooks();

        for (int i = 0; i < readHistory.length; i++) {
          if (readHistory[i].book.id == id) {
            readHistory[i] = ReadHistoryItem(
              book: updatedBook,
              readAt: readHistory[i].readAt,
            );
          }
        }
        readHistory.refresh();

        Get.back();
        Get.back();
        _showMessage('Diperbarui', 'Data buku berhasil diperbarui.');
      } else {
        _showMessage(
          'Gagal Memperbarui',
          'Kode status: ${response.statusCode}.',
          isError: true,
        );
      }
    } catch (e) {
      _showMessage(
        'Kesalahan Jaringan',
        'Gagal memperbarui data buku.',
        isError: true,
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> deleteBook(String id) async {
    try {
      isLoading.value = true;
      final response = await http.delete(Uri.parse('$baseUrl/$id'));

      if (response.statusCode == 200) {
        bookList.removeWhere((b) => b.id == id);
        filteredBookList.removeWhere((b) => b.id == id);
        readHistory.removeWhere((item) => item.book.id == id);

        Get.back();
        _showMessage('Dihapus', 'Buku berhasil dihapus dari koleksi.', isError: true);
      } else {
        _showMessage(
          'Gagal Menghapus',
          'Kode status: ${response.statusCode}.',
          isError: true,
        );
      }
    } catch (e) {
      _showMessage(
        'Kesalahan Jaringan',
        'Gagal menghapus data buku.',
        isError: true,
      );
    } finally {
      isLoading.value = false;
    }
  }

  void searchBooks(String query) {
    _lastQuery.value = query;
    final q = query.trim().toLowerCase();

    if (q.isEmpty) {
      filteredBookList.assignAll(bookList);
      return;
    }

    filteredBookList.assignAll(
      bookList.where((book) =>
      book.title.toLowerCase().contains(q) ||
          book.author.toLowerCase().contains(q) ||
          book.category.toLowerCase().contains(q) ||
          book.description.toLowerCase().contains(q)),
    );
  }

  void recordReadHistory(Book book) {
    readHistory.removeWhere((item) =>
    (book.id.isNotEmpty && item.book.id == book.id) ||
        item.book.title.toLowerCase() == book.title.toLowerCase());

    readHistory.insert(
      0,
      ReadHistoryItem(book: book, readAt: DateTime.now()),
    );
  }

  void clearHistory() {
    readHistory.clear();
  }
}