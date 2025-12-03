class Product {
  final String userId;
  final String id;
  final String title;
  final String body;

  Product({required this.userId, required this.id, required this.title, required this.body});

  Product copyWith({String? userId, String? id, String? title, String? body}) =>
      Product(userId: userId ?? this.userId, id: id ?? this.id, title: title ?? this.title, body: body ?? this.body);

  factory Product.fromJson(Map<String, dynamic> json) => Product(
    userId: json["userId"].toString(),
    id: json["id"].toString(),
    title: json["title"].toString(),
    body: json["body"].toString(),
  );

  Map<String, dynamic> toJson() => {"userId": userId, "id": id, "title": title, "body": body};
}
