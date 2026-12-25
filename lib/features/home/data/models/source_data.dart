class SourceData {
  SourceData({required this.id, required this.name});

  final String id;
  final String name;

  factory SourceData.fromJson(Map<String, dynamic> json) {
    return SourceData(id: json["id"], name: json["name"]);
  }
}
