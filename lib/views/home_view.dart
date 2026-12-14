import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/book_controller.dart';
import '../models/book_model.dart';
import 'form_view.dart';
import 'detail_view.dart';
import 'history_view.dart';
import 'profile_view.dart';

class HomeView extends StatelessWidget {
  HomeView({super.key});

  final TextEditingController _searchController = TextEditingController();
  final RxString _searchQuery = ''.obs;
  final RxString _selectedFilterCategory = 'Semua'.obs;
  final RxInt _currentTab = 0.obs;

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
    if (trimmed.isEmpty) return 'Umum';
    return trimmed[0].toUpperCase() + trimmed.substring(1);
  }

  List<String> _buildCategoryFilters(List<Book> books) {
    final Set<String> set = {'Semua', 'Teknologi', 'Novel', 'Sejarah', 'Sains'};
    for (final book in books) {
      final cat = _formatLabel(book.category);
      if (cat.isNotEmpty) {
        set.add(cat);
      }
    }
    return set.toList();
  }

  Widget _buildCatalogTab(BookController bookController) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 840),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 6),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF1E2A78).withValues(alpha: 0.06),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Obx(() => TextField(
                  controller: _searchController,
                  onChanged: (value) {
                    _searchQuery.value = value;
                    bookController.searchBooks(value);
                  },
                  decoration: InputDecoration(
                    hintText: 'Cari judul buku...',
                    hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 14),
                    prefixIcon: const Icon(
                      Icons.search_rounded,
                      color: Color(0xFF3F51B5),
                    ),
                    suffixIcon: _searchQuery.value.isNotEmpty
                        ? IconButton(
                      tooltip: 'Hapus pencarian',
                      icon: const Icon(Icons.close_rounded, color: Colors.grey),
                      onPressed: () {
                        _searchController.clear();
                        _searchQuery.value = '';
                        bookController.searchBooks('');
                      },
                    )
                        : null,
                    contentPadding: const EdgeInsets.symmetric(vertical: 15),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide.none,
                    ),
                  ),
                )),
              ),
            ),
            SizedBox(
              height: 46,
              child: Obx(() {
                final filters = _buildCategoryFilters(bookController.bookList);
                final activeFilter = _selectedFilterCategory.value;

                return ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  itemCount: filters.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    final label = filters[index];
                    final isSelected = activeFilter.toLowerCase() == label.toLowerCase();

                    return ChoiceChip(
                      label: Text(
                        label,
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                          color: isSelected ? Colors.white : const Color(0xFF3A4256),
                        ),
                      ),
                      selected: isSelected,
                      selectedColor: const Color(0xFF3F51B5),
                      backgroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                        side: BorderSide(
                          color: isSelected ? const Color(0xFF3F51B5) : Colors.grey.shade300,
                        ),
                      ),
                      onSelected: (_) => _selectedFilterCategory.value = label,
                    );
                  },
                );
              }),
            ),
            Expanded(
              child: Obx(() {
                if (bookController.isLoading.value && bookController.bookList.isEmpty) {
                  return const Center(child: CircularProgressIndicator());
                }

                final activeFilter = _selectedFilterCategory.value;
                final List<Book> displayedBooks = bookController.filteredBookList.where((book) {
                  if (activeFilter == 'Semua') return true;
                  return _formatLabel(book.category).toLowerCase() == activeFilter.toLowerCase();
                }).toList();

                if (displayedBooks.isEmpty) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24.0),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(18),
                            decoration: BoxDecoration(
                              color: const Color(0xFF3F51B5).withValues(alpha: 0.08),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.menu_book_rounded,
                              size: 44,
                              color: Color(0xFF3F51B5),
                            ),
                          ),
                          const SizedBox(height: 14),
                          const Text(
                            'Belum ada buku yang cocok',
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF1E2433),
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Coba ganti filter kategori, kata kunci pencarian, atau tambahkan buku baru.',
                            textAlign: TextAlign.center,
                            style: TextStyle(fontSize: 13.5, color: Colors.grey.shade600),
                          ),
                        ],
                      ),
                    ),
                  );
                }

                return RefreshIndicator(
                  color: const Color(0xFF3F51B5),
                  onRefresh: () => bookController.fetchBooks(),
                  child: ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 6, 16, 96),
                    itemCount: displayedBooks.length,
                    itemBuilder: (context, index) {
                      final Book book = displayedBooks[index];
                      final accent = _categoryColor(book.category);
                      final categoryLabel = _formatLabel(book.category);

                      return Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFF1E2433).withValues(alpha: 0.05),
                              blurRadius: 12,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: InkWell(
                            onTap: () => Get.to(() => DetailView(book: book)),
                            child: IntrinsicHeight(
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  Container(width: 5, color: accent),
                                  Expanded(
                                    child: Padding(
                                      padding: const EdgeInsets.all(14),
                                      child: Row(
                                        children: [
                                          Container(
                                            width: 50,
                                            height: 50,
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
                                          const SizedBox(width: 14),
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  _formatLabel(book.title),
                                                  maxLines: 1,
                                                  overflow: TextOverflow.ellipsis,
                                                  style: const TextStyle(
                                                    fontSize: 16,
                                                    fontWeight: FontWeight.w700,
                                                    color: Color(0xFF1E2433),
                                                  ),
                                                ),
                                                const SizedBox(height: 4),
                                                Row(
                                                  children: [
                                                    Icon(
                                                      Icons.person_outline_rounded,
                                                      size: 14,
                                                      color: Colors.grey.shade600,
                                                    ),
                                                    const SizedBox(width: 4),
                                                    Flexible(
                                                      child: Text(
                                                        _formatLabel(book.author),
                                                        maxLines: 1,
                                                        overflow: TextOverflow.ellipsis,
                                                        style: TextStyle(
                                                          fontSize: 13.5,
                                                          color: Colors.grey.shade700,
                                                        ),
                                                      ),
                                                    ),
                                                    if (book.year.isNotEmpty) ...[
                                                      Text(
                                                        '  •  ',
                                                        style:
                                                        TextStyle(color: Colors.grey.shade400),
                                                      ),
                                                      Text(
                                                        book.year,
                                                        style: TextStyle(
                                                          fontSize: 13,
                                                          fontWeight: FontWeight.w600,
                                                          color: Colors.grey.shade600,
                                                        ),
                                                      ),
                                                    ],
                                                  ],
                                                ),
                                                const SizedBox(height: 8),
                                                Container(
                                                  padding: const EdgeInsets.symmetric(
                                                    horizontal: 10,
                                                    vertical: 3.5,
                                                  ),
                                                  decoration: BoxDecoration(
                                                    color: accent.withValues(alpha: 0.12),
                                                    borderRadius: BorderRadius.circular(20),
                                                  ),
                                                  child: Text(
                                                    categoryLabel,
                                                    style: TextStyle(
                                                      fontSize: 11.5,
                                                      fontWeight: FontWeight.w600,
                                                      color: accent,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          const SizedBox(width: 6),
                                          Icon(
                                            Icons.chevron_right_rounded,
                                            color: Colors.grey.shade400,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final BookController bookController = Get.find<BookController>();

    return Obx(() {
      final tab = _currentTab.value;
      String titleText = 'BookShelf';
      String subtitleText = '${bookController.bookList.length} koleksi buku tersimpan';

      if (tab == 1) {
        titleText = 'Histori Baca';
        subtitleText = 'Riwayat buku yang baru dibuka';
      } else if (tab == 2) {
        titleText = 'Profil Pengguna';
        subtitleText = 'Informasi akun & aktivitas baca';
      }

      return Scaffold(
        backgroundColor: const Color(0xFFF3F5FA),
        appBar: AppBar(
          elevation: 0,
          toolbarHeight: 76,
          flexibleSpace: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF1E2A78), Color(0xFF3F51B5), Color(0xFF5C6BC0)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                titleText,
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 22,
                  letterSpacing: 0.2,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                subtitleText,
                style: const TextStyle(fontSize: 12.5, color: Colors.white70),
              ),
            ],
          ),
          foregroundColor: Colors.white,
          actions: [
            if (tab == 0)
              Container(
                margin: const EdgeInsets.only(right: 12),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: IconButton(
                  tooltip: 'Muat ulang data',
                  onPressed: () => bookController.fetchBooks(),
                  icon: const Icon(Icons.refresh_rounded),
                ),
              ),
          ],
        ),
        body: IndexedStack(
          index: tab,
          children: [
            _buildCatalogTab(bookController),
            const HistoryView(),
            const ProfileView(),
          ],
        ),
        floatingActionButton: tab == 0
            ? FloatingActionButton.extended(
          backgroundColor: const Color(0xFF3F51B5),
          foregroundColor: Colors.white,
          elevation: 4,
          onPressed: () => Get.to(() => FormView()),
          icon: const Icon(Icons.add_rounded),
          label: const Text(
            'Tambah Buku',
            style: TextStyle(fontWeight: FontWeight.w600),
          ),
        )
            : null,
        bottomNavigationBar: NavigationBar(
          selectedIndex: tab,
          onDestinationSelected: (index) => _currentTab.value = index,
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.library_books_outlined),
              selectedIcon: Icon(Icons.library_books_rounded),
              label: 'Koleksi',
            ),
            NavigationDestination(
              icon: Icon(Icons.history_outlined),
              selectedIcon: Icon(Icons.history_rounded),
              label: 'Histori',
            ),
            NavigationDestination(
              icon: Icon(Icons.person_outline_rounded),
              selectedIcon: Icon(Icons.person_rounded),
              label: 'Profil',
            ),
          ],
        ),
      );
    });
  }
}