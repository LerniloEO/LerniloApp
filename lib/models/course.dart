import '../database.dart';

class Course {
  final List<Unit> units;
  final int currentUnitIndex;
  final String lang;

  const Course({
    required this.units,
    required this.currentUnitIndex,
    required this.lang,
  });
}

class Manifest {
  final int version;
  final List<ManifestLanguage> languages;

  const Manifest({required this.version, required this.languages});

  factory Manifest.fromJson(Map<String, dynamic> json) {
    return Manifest(
      version: json["version"] as int,
      languages: (json["languages"] as List<dynamic>)
          .map((lang) => ManifestLanguage.fromJson(lang))
          .toList(),
    );
  }
}

class ManifestLanguage {
  final String id;
  final String name;
  final String assetName;
  final String version;
  final String sha256;
  final int size;
  String? downloadUrl;

  ManifestLanguage({
    required this.id,
    required this.name,
    required this.assetName,
    required this.version,
    required this.sha256,
    required this.size,
    required this.downloadUrl,
  });

  factory ManifestLanguage.fromJson(
    Map<String, dynamic> json, {
    String? downloadUrl,
  }) {
    return ManifestLanguage(
      id: json["id"] as String,
      name: json["name"] as String,
      assetName: json["asset_name"] as String,
      version: json["version"] as String,
      sha256: json["sha256"] as String,
      size: json["size"] as int,
      downloadUrl: downloadUrl,
    );
  }
}
