import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'dart:io'; // لاستخدام نوع File بدلاً من PlatformFile

// تغيير النوع من قائمة ملفات إلى ملف واحد اختياري
final attachmentsProvider = StateProvider<File?>((ref) {
  return null; 
});