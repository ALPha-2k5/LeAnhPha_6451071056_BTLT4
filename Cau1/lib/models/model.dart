class User {
  final String name;
  final String email;
  final String password;
  final bool isAgreed;

  User({required this.name, required this.email, required this.password, required this.isAgreed});

  @override
  String toString() {
    return 'User{name: $name, email: $email, password: $password, isAgreed: $isAgreed}';
  }
}

