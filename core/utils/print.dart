import 'dart:convert';
import 'dart:developer';

pr([val, String? name, bool encode = false]) {
  if (encode) {
    return log(jsonEncode(val), name: name ?? "LOGGER");
  } else {
    log(val.toString(), name: name ?? "LOGGER");
  }
}

String txt(String text) => text;
