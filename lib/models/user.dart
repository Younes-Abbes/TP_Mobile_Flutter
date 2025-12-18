class User {
  final String userName;
  final String email;
  final String birthdate;
  final String address;
  final String password;

  User({
    required this.userName,
    required this.email,
    required this.birthdate,
    required this.address,
    required this.password,
  });

  // Convert User to Map for storage
  Map<String, dynamic> toMap() {
    return {
      'userName': userName,
      'email': email,
      'birthdate': birthdate,
      'address': address,
      'password': password,
    };
  }

  // Create User from Map
  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      userName: map['userName'] ?? '',
      email: map['email'] ?? '',
      birthdate: map['birthdate'] ?? '',
      address: map['address'] ?? '',
      password: map['password'] ?? '',
    );
  }
}
