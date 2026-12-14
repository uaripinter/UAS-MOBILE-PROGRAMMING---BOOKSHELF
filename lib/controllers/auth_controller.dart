import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AuthController extends GetxController {
  final RxBool isLoggedIn = false.obs;
  final RxString userName = ''.obs;
  final RxString userEmail = ''.obs;
  final RxString userRole = 'Mahasiswa'.obs;

  void login({
    required String name,
    required String email,
    String role = 'Mahasiswa',
  }) {
    final cleanName = name.trim();
    final cleanEmail = email.trim();

    userName.value = cleanName.isEmpty ? 'Pengguna BookShelf' : cleanName;
    userEmail.value = cleanEmail.isEmpty ? 'user@bookshelf.app' : cleanEmail;
    userRole.value = role;
    isLoggedIn.value = true;

    Get.snackbar(
      'Berhasil Masuk',
      'Selamat datang, ${userName.value}!',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: const Color(0xFF283593),
      colorText: Colors.white,
      margin: const EdgeInsets.all(12),
    );
  }

  void logout() {
    isLoggedIn.value = false;
    userName.value = '';
    userEmail.value = '';
  }
}