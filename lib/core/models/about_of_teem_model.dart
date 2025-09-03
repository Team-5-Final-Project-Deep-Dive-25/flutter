class AboutOfTeamModel {
  String id;
  String name;
  String description;
  String track;
  String imageUrl;

  AboutOfTeamModel({
    required this.id,
    required this.name,
    required this.description,
    required this.track,
    required this.imageUrl,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'track': track,
      'imageUrl': imageUrl,
    };
  }

  factory AboutOfTeamModel.fromJson(Map<String, dynamic> json) {
    return AboutOfTeamModel(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      track: json['track'],
      imageUrl: json['imageUrl'],
    );
  }
}
