class Teacher {
  final int? id;
  final String firstName;
  final String lastName;
  final String email;
  final String phone;

  Teacher({
    this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.phone,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'firstName': firstName,
    'lastName': lastName,
    'email': email,
    'phone': phone,
  };

  factory Teacher.fromMap(Map<String, dynamic> map) => Teacher(
    id: map['id'],
    firstName: map['firstName'],
    lastName: map['lastName'],
    email: map['email'],
    phone: map['phone'],
  );
}
