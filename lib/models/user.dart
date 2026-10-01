class EmailAddressAlreadyExists implements Exception {}

class InvalidEmailAddress implements Exception {}

class User {
  final String email;
  final String name;
  final bool isSuperuser;
  final String id;
  final String lang;

  const User({
    required this.email,
    required this.name,
    required this.isSuperuser,
    required this.id,
    required this.lang,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      email: json["email"] as String,
      name: json["name"] as String,
      isSuperuser: json["is_superuser"] as bool,
      id: json["id"] as String,
      lang: json["lang"] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "email": email,
      "name": name,
      "is_superuser": isSuperuser,
      "id": id,
      "lang": lang,
    };
  }
}
