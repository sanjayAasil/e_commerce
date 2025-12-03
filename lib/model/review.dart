class Review {
  final String postId;
  final String id;
  final String name;
  final String email;
  final String body;
  final bool isLocal;

  Review({
    required this.postId,
    this.isLocal = true,
    required this.id,
    required this.name,
    required this.email,
    required this.body,
  });

  Review copyWith({String? postId, String? id, String? name, String? email, String? body}) => Review(
    postId: postId ?? this.postId,
    id: id ?? this.id,
    name: name ?? this.name,
    email: email ?? this.email,
    body: body ?? this.body,
  );

  factory Review.fromJson(Map<String, dynamic> json) => Review(
    postId: json["postId"].toString(),
    id: json["id"].toString(),
    name: json["name"].toString(),
    email: json["email"].toString(),
    body: json["body"].toString(),
  );

  Map<String, dynamic> toJson() => {"postId": postId, "id": id, "name": name, "email": email, "body": body};
}
