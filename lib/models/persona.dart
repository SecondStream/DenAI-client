import 'dart:convert';

import 'package:den_ai/models/crop_data.dart';
import 'package:path/path.dart' as p;

abstract class Persona {
  final String? avatar;
  final String? crop;

  Persona({this.avatar, this.crop});

  String? getAvatar(String baseUrl) =>
      avatar != null && avatar!.isNotEmpty && !avatar!.contains('default')
      ? p.join(baseUrl, avatar)
      : null;

  CropData? getCropData() {
    if (crop == null || crop!.isEmpty) return null;
    final validJson = crop!.replaceAll("'", '"');
    final Map<String, dynamic> map = jsonDecode(validJson);
    return CropData.fromJson(map);
  }
}

abstract class PlacedPersona extends Persona {
  final String? background;

  PlacedPersona({super.avatar, super.crop, this.background});

  String? getBackground(String baseUrl) =>
      background != null && background!.isNotEmpty ? p.join(baseUrl, background) : null;
}
