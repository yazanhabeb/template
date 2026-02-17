import 'package:flutter_riverpod/flutter_riverpod.dart';

enum TypesMainHome { scuduleThikra, instantCamera }

final typesMainHomeProvider = StateProvider<TypesMainHome>(
  (ref) => TypesMainHome.scuduleThikra,
);

