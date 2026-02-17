import 'package:flutter_riverpod/flutter_riverpod.dart';

final startDateTimeProvider = StateProvider<DateTime?>((ref) => null);

final endDateTimeProvider = StateProvider<DateTime?>((ref) => null);

final selectedPackageIdProvider = StateProvider<String?>((ref) => null);

final allowGalleryUploadProvider = StateProvider<bool>((ref) => false);

final allowViewOthersMediaProvider = StateProvider<bool>((ref) => false);

final allowShortMessageProvider = StateProvider<bool>((ref) => false);

final allowShortVideoProvider = StateProvider<bool>((ref) => false);

final requireHostApprovalProvider = StateProvider<bool>((ref) => false);

final makeEventPublicAfterExpiryProvider = StateProvider<bool>((ref) => false);

final allowPrintedAlbumProvider = StateProvider<bool>((ref) => false);

final allowGiftsProvider = StateProvider<bool>((ref) => false);
