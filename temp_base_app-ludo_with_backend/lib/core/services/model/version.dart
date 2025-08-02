import 'dart:convert';

Version versionFromJson(String str) => Version.fromJson(json.decode(str));

String versionToJson(Version data) => json.encode(data.toJson());

class Version {
  String version;

  Version({
    required this.version,
  });

  factory Version.fromJson(Map<String, dynamic> json) => Version(
    version: json["version"],
  );

  Map<String, dynamic> toJson() => {
    "version": version,
  };
}
