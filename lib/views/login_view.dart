import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/auth_controller.dart';

class LoginView extends StatelessWidget {
  LoginView({super.key});

  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final RxString _role = 'Mahasiswa'.obs;

  OutlineInputBorder _border(Color color, {double width = 1.2}) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(13),
      borderSide: BorderSide(color: color, width: width),
    );
  }

  @override
  Widget build(BuildContext context) {
    final AuthController authController = Get.find<AuthController>();

    return Scaffold(
      backgroundColor: const Color(0xFFF3F5FA),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 460),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(22),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF1E2433).withValues(alpha: 0.07),
                    blurRadius: 16,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    padding: const EdgeInsets.all(22),
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Color(0xFF1E2A78), Color(0xFF3F51B5), Color(0xFF5C6BC0)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
                    ),
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.auto_stories_rounded, color: Colors.white, size: 36),
                        SizedBox(height: 12),
                        Text(
                          'Masuk ke BookShelf',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Kelola koleksi buku, deskripsi, dan histori baca.',
                          style: TextStyle(color: Colors.white70, fontSize: 13),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          TextFormField(
                            controller: _nameController,
                            decoration: InputDecoration(
                              labelText: 'Nama Lengkap',
                              prefixIcon: const Icon(
                                Icons.person_rounded,
                                color: Color(0xFF3F51B5),
                              ),
                              enabledBorder: _border(Colors.grey.shade300),
                              focusedBorder: _border(const Color(0xFF3F51B5), width: 1.8),
                              errorBorder: _border(Colors.red.shade400),
                              focusedErrorBorder: _border(Colors.red.shade600, width: 1.8),
                            ),
                            validator: (v) =>
                            (v == null || v.trim().isEmpty) ? 'Nama wajib diisi!' : null,
                          ),
                          const SizedBox(height: 14),
                          TextFormField(
                            controller: _emailController,
                            keyboardType: TextInputType.emailAddress,
                            decoration: InputDecoration(
                              labelText: 'Email atau NIM',
                              prefixIcon: const Icon(
                                Icons.badge_rounded,
                                color: Color(0xFF3F51B5),
                              ),
                              enabledBorder: _border(Colors.grey.shade300),
                              focusedBorder: _border(const Color(0xFF3F51B5), width: 1.8),
                              errorBorder: _border(Colors.red.shade400),
                              focusedErrorBorder: _border(Colors.red.shade600, width: 1.8),
                            ),
                            validator: (v) => (v == null || v.trim().isEmpty)
                                ? 'Email atau NIM wajib diisi!'
                                : null,
                          ),
                          const SizedBox(height: 14),
                          Obx(() => DropdownButtonFormField<String>(
                            value: _role.value,
                            decoration: InputDecoration(
                              labelText: 'Peran / Status',
                              prefixIcon: const Icon(
                                Icons.school_rounded,
                                color: Color(0xFF3F51B5),
                              ),
                              enabledBorder: _border(Colors.grey.shade300),
                              focusedBorder:
                              _border(const Color(0xFF3F51B5), width: 1.8),
                            ),
                            items: const [
                              DropdownMenuItem(value: 'Mahasiswa', child: Text('Mahasiswa')),
                              DropdownMenuItem(value: 'Dosen', child: Text('Dosen')),
                              DropdownMenuItem(value: 'Pembaca Umum', child: Text('Pembaca Umum')),
                            ],
                            onChanged: (val) {
                              if (val != null) _role.value = val;
                            },
                          )),
                          const SizedBox(height: 22),
                          SizedBox(
                            height: 50,
                            child: ElevatedButton.icon(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF3F51B5),
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14),
                                ),
                              ),
                              onPressed: () {
                                if (_formKey.currentState!.validate()) {
                                  authController.login(
                                    name: _nameController.text,
                                    email: _emailController.text,
                                    role: _role.value,
                                  );
                                }
                              },
                              icon: const Icon(Icons.login_rounded),
                              label: const Text(
                                'Masuk',
                                style: TextStyle(fontSize: 15.5, fontWeight: FontWeight.w700),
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