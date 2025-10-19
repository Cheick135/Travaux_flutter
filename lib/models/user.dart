class User {
  final int? id;
  final String username;
  final String password;
  final String email;
  final String dateNaissance;

  User({this.id, required this.username, required this.password, required this.email, required this.dateNaissance});

  Map<String, dynamic> toMap() => {
    'id': id,
    'username': username,
    'password': password,
    'email': email,
    'dateNaissance': dateNaissance,
  };

  factory User.fromMap(Map<String, dynamic> map) => User(
    id: map['id'],
    username: map['username'],
    password: map['password'],
    email: map['email'],
    dateNaissance: map['dateNaissance'],
  );
}
