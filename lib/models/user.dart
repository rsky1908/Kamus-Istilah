class AppUser {
  final String name;
  final String email;
  final String password;

  const AppUser({
    required this.name,
    required this.email,
    required this.password,
  });

  Map<String, dynamic> toMap() => {
        'name': name,
        'email': email,
        'password': password,
      };

  factory AppUser.fromMap(Map<String, dynamic> m) => AppUser(
        name: m['name'],
        email: m['email'],
        password: m['password'],
      );

  String get initials =>
      name.length >= 2 ? name.substring(0, 2).toUpperCase() : name.toUpperCase();

  String get firstName => name.split(' ').first;
}
