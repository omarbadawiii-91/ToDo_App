class Usermodel {
  final String? id;
  final String? name;
  final String? email;

  Usermodel({this.id, this.name, this.email});
 Usermodel.fromJson(Map<String, dynamic> json) : this(
    id: json['id'],
    name: json['name'],
    email: json['email'],
  );

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
    };
  }
}