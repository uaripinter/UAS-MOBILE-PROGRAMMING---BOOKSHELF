import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/book_controller.dart';
import '../models/book_model.dart';

class FormView extends StatelessWidget {
  final Book? book;
  FormView({super.key, this.book});

  final _formKey = GlobalKey<FormState>();
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _authorController = TextEditingController();
  final TextEditingController _yearController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _customCategoryController = TextEditingController();

  final List<String> categories = [
    'Teknologi',
    'Novel',
    'Sejarah',
    'Sains',
    'Lainnya',
  ];
  final RxString selectedCategory = 'Teknologi'.obs;

  OutlineInputBorder _inputBorder(Color color, {double width = 1.2}) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(13),
      borderSide: BorderSide(color: color, width: width),
    );
  }

  String _formatTitle(String text) {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return '';
    return trimmed[0].toUpperCase() + trimmed.substring(1);
  }

  @override
  Widget build(BuildContext context) {
    final BookController bookController = Get.find<BookController>();
    final bool isEdit = book != null;

    if (book != null) {
      _titleController.text = book!.title;
      _authorController.text = book!.author;
      _yearController.text = book!.year;
      _descriptionController.text = book!.description;

      final matchedCategory = categories.firstWhere(
            (cat) => cat.toLowerCase() == book!.category.trim().toLowerCase(),
        orElse: () => 'Lainnya',
      );

      selectedCategory.value = matchedCategory;
      if (matchedCategory == 'Lainnya') {
        _customCategoryController.text = book!.category;
      }
    }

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
        title: Text(
          isEdit ? 'Edit Buku' : 'Tambah Buku Baru',
          style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 20),
        ),
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 700),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Container(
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
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    height: 8,
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Color(0xFF283593), Color(0xFF5C6BC0)],
                      ),
                      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF4F6FC),
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(color: Colors.indigo.shade100),
                            ),
                            child: Row(
                              children: [
                                Container(
                                  width: 42,
                                  height: 42,
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF3F51B5).withValues(alpha: 0.12),
                                    borderRadius: BorderRadius.circular(11),
                                  ),
                                  child: Icon(
                                    isEdit ? Icons.edit_note_rounded : Icons.library_add_rounded,
                                    color: const Color(0xFF3F51B5),
                                    size: 23,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        isEdit ? 'Perbarui Informasi Buku' : 'Tambahkan Koleksi Baru',
                                        style: const TextStyle(
                                          fontSize: 14.5,
                                          fontWeight: FontWeight.w700,
                                          color: Color(0xFF1E2433),
                                        ),
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        isEdit
                                            ? 'Buku: ${_formatTitle(book!.title)}'
                                            : 'Isi data buku di bawah ini dengan lengkap.',
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontSize: 12.5,
                                          color: Colors.grey.shade600,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 20),

                          TextFormField(
                            controller: _titleController,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                              color: Color(0xFF1E2433),
                            ),
                            decoration: InputDecoration(
                              labelText: 'Judul Buku',
                              prefixIcon: const Icon(
                                Icons.bookmark_rounded,
                                color: Color(0xFF3F51B5),
                              ),
                              filled: true,
                              fillColor: const Color(0xFFFAFBFD),
                              enabledBorder: _inputBorder(Colors.grey.shade300),
                              focusedBorder: _inputBorder(const Color(0xFF3F51B5), width: 1.8),
                              errorBorder: _inputBorder(Colors.red.shade400),
                              focusedErrorBorder: _inputBorder(Colors.red.shade600, width: 1.8),
                            ),
                            validator: (value) => value == null || value.trim().isEmpty
                                ? 'Judul buku tidak boleh kosong!'
                                : null,
                          ),
                          const SizedBox(height: 16),

                          TextFormField(
                            controller: _authorController,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                              color: Color(0xFF1E2433),
                            ),
                            decoration: InputDecoration(
                              labelText: 'Penulis',
                              prefixIcon: const Icon(
                                Icons.person_rounded,
                                color: Color(0xFF3F51B5),
                              ),
                              filled: true,
                              fillColor: const Color(0xFFFAFBFD),
                              enabledBorder: _inputBorder(Colors.grey.shade300),
                              focusedBorder: _inputBorder(const Color(0xFF3F51B5), width: 1.8),
                              errorBorder: _inputBorder(Colors.red.shade400),
                              focusedErrorBorder: _inputBorder(Colors.red.shade600, width: 1.8),
                            ),
                            validator: (value) => value == null || value.trim().isEmpty
                                ? 'Nama penulis tidak boleh kosong!'
                                : null,
                          ),
                          const SizedBox(height: 16),

                          TextFormField(
                            controller: _yearController,
                            keyboardType: TextInputType.number,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                              color: Color(0xFF1E2433),
                            ),
                            decoration: InputDecoration(
                              labelText: 'Tahun Terbit',
                              prefixIcon: const Icon(
                                Icons.calendar_today_rounded,
                                color: Color(0xFF3F51B5),
                              ),
                              filled: true,
                              fillColor: const Color(0xFFFAFBFD),
                              enabledBorder: _inputBorder(Colors.grey.shade300),
                              focusedBorder: _inputBorder(const Color(0xFF3F51B5), width: 1.8),
                              errorBorder: _inputBorder(Colors.red.shade400),
                              focusedErrorBorder: _inputBorder(Colors.red.shade600, width: 1.8),
                            ),
                            validator: (value) => value == null || value.trim().isEmpty
                                ? 'Tahun terbit tidak boleh kosong!'
                                : null,
                          ),
                          const SizedBox(height: 16),

                          Obx(() => DropdownButtonFormField<String>(
                            value: selectedCategory.value,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                              color: Color(0xFF1E2433),
                            ),
                            decoration: InputDecoration(
                              labelText: 'Kategori',
                              prefixIcon: const Icon(
                                Icons.category_rounded,
                                color: Color(0xFF3F51B5),
                              ),
                              filled: true,
                              fillColor: const Color(0xFFFAFBFD),
                              enabledBorder: _inputBorder(Colors.grey.shade300),
                              focusedBorder:
                              _inputBorder(const Color(0xFF3F51B5), width: 1.8),
                            ),
                            items: categories.map((String cat) {
                              return DropdownMenuItem<String>(
                                value: cat,
                                child: Text(cat),
                              );
                            }).toList(),
                            onChanged: (String? newValue) {
                              if (newValue != null) {
                                selectedCategory.value = newValue;
                              }
                            },
                          )),

                          Obx(() {
                            if (selectedCategory.value == 'Lainnya') {
                              return Padding(
                                padding: const EdgeInsets.only(top: 16),
                                child: TextFormField(
                                  controller: _customCategoryController,
                                  style: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w500,
                                    color: Color(0xFF1E2433),
                                  ),
                                  decoration: InputDecoration(
                                    labelText: 'Tulis Kategori Lainnya',
                                    hintText: 'Contoh: Resep, Komik, Biografi',
                                    prefixIcon: const Icon(
                                      Icons.edit_note_rounded,
                                      color: Color(0xFF3F51B5),
                                    ),
                                    filled: true,
                                    fillColor: const Color(0xFFFAFBFD),
                                    enabledBorder: _inputBorder(Colors.grey.shade300),
                                    focusedBorder:
                                    _inputBorder(const Color(0xFF3F51B5), width: 1.8),
                                    errorBorder: _inputBorder(Colors.red.shade400),
                                    focusedErrorBorder:
                                    _inputBorder(Colors.red.shade600, width: 1.8),
                                  ),
                                  validator: (value) {
                                    if (selectedCategory.value == 'Lainnya' &&
                                        (value == null || value.trim().isEmpty)) {
                                      return 'Silakan ketik nama kategori lainnya!';
                                    }
                                    return null;
                                  },
                                ),
                              );
                            }
                            return const SizedBox.shrink();
                          }),

                          const SizedBox(height: 16),

                          TextFormField(
                            controller: _descriptionController,
                            maxLines: 4,
                            style: const TextStyle(
                              fontSize: 14.5,
                              fontWeight: FontWeight.w500,
                              color: Color(0xFF1E2433),
                            ),
                            decoration: InputDecoration(
                              labelText: 'Deskripsi Buku',
                              hintText: 'Ringkasan isi buku atau catatan singkat...',
                              alignLabelWithHint: true,
                              prefixIcon: const Padding(
                                padding: EdgeInsets.only(bottom: 58),
                                child: Icon(
                                  Icons.description_rounded,
                                  color: Color(0xFF3F51B5),
                                ),
                              ),
                              filled: true,
                              fillColor: const Color(0xFFFAFBFD),
                              enabledBorder: _inputBorder(Colors.grey.shade300),
                              focusedBorder: _inputBorder(const Color(0xFF3F51B5), width: 1.8),
                            ),
                          ),

                          const SizedBox(height: 26),

                          SizedBox(
                            height: 52,
                            child: ElevatedButton.icon(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF3F51B5),
                                foregroundColor: Colors.white,
                                elevation: 2,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14),
                                ),
                              ),
                              onPressed: () {
                                if (_formKey.currentState!.validate()) {
                                  final String finalCategory = selectedCategory.value == 'Lainnya'
                                      ? _customCategoryController.text.trim()
                                      : selectedCategory.value;

                                  if (!isEdit) {
                                    bookController.addBook(
                                      _titleController.text.trim(),
                                      _authorController.text.trim(),
                                      _yearController.text.trim(),
                                      finalCategory,
                                      _descriptionController.text.trim(),
                                    );
                                  } else {
                                    bookController.updateBook(
                                      book!.id,
                                      _titleController.text.trim(),
                                      _authorController.text.trim(),
                                      _yearController.text.trim(),
                                      finalCategory,
                                      _descriptionController.text.trim(),
                                    );
                                  }
                                }
                              },
                              icon: Icon(
                                isEdit ? Icons.check_circle_rounded : Icons.save_rounded,
                                size: 20,
                              ),
                              label: Text(
                                isEdit ? 'Perbarui Buku' : 'Simpan Buku',
                                style: const TextStyle(
                                  fontSize: 15.5,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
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
      ),
    );
  }
}