import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../navigation/app_routes.dart';

class AuthController extends GetxController {
  final phoneNumber = ''.obs;
  final otpCode = ''.obs;
  final isLoading = false.obs;
  final resendCountdown = 120.obs; // 2 minutes

  // Called when user taps "পরবর্তী →" on login screen
  void submitPhone(String phone) {
    final cleaned = phone.trim();
    if (cleaned.isEmpty || cleaned.length < 10) {
      Get.snackbar(
        'ত্রুটি',
        'সঠিক মোবাইল নম্বর দিন',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.shade100,
        colorText: Colors.red.shade900,
        margin: const EdgeInsets.all(16),
        borderRadius: 12,
      );
      return;
    }
    phoneNumber.value = cleaned;
    Get.toNamed(AppRoutes.otp);
    _startResendTimer();
  }

  // Called when user taps "যাচাই করুন" on OTP screen
  void verifyOtp(String otp) {
    if (otp.trim().length < 6) {
      Get.snackbar(
        'ত্রুটি',
        '৬-সংখ্যার OTP লিখুন',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.shade100,
        colorText: Colors.red.shade900,
        margin: const EdgeInsets.all(16),
        borderRadius: 12,
      );
      return;
    }
    isLoading.value = true;
    // Simulate OTP verification (any 6-digit OTP works in mock)
    Future.delayed(const Duration(milliseconds: 800), () {
      isLoading.value = false;
      Get.offAllNamed(AppRoutes.shell);
    });
  }

  void resendOtp() {
    resendCountdown.value = 120;
    _startResendTimer();
    Get.snackbar(
      'OTP পাঠানো হয়েছে',
      '${AppRoutes.otp} নম্বরে নতুন OTP পাঠানো হয়েছে',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.green.shade100,
      colorText: Colors.green.shade900,
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
    );
  }

  void _startResendTimer() {
    resendCountdown.value = 120;
    _tick();
  }

  void _tick() {
    if (resendCountdown.value <= 0) return;
    Future.delayed(const Duration(seconds: 1), () {
      if (resendCountdown.value > 0) {
        resendCountdown.value--;
        _tick();
      }
    });
  }

  String get formattedPhone => '+880 ${phoneNumber.value}';

  String get timerDisplay {
    final m = resendCountdown.value ~/ 60;
    final s = resendCountdown.value % 60;
    return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }
}
