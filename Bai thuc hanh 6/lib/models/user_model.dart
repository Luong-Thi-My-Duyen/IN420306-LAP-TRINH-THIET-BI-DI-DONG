class AppUser {
  final String uid;
  final String email;
  final String fullName;
  final String role; // 'admin' | 'user'

  const AppUser({
    required this.uid,
    required this.email,
    required this.fullName,
    required this.role,
  });

  bool get isAdmin => role.toLowerCase() == 'admin';

  Map<String, dynamic> toMap() => {
    'uid': uid,
    'email': email,
    'fullName': fullName,
    'role': role,
  };

  factory AppUser.fromMap(String uid, Map<dynamic, dynamic> map) {
    return AppUser(
      uid: uid,
      email: (map['email'] ?? '').toString(),
      fullName: (map['fullName'] ?? '').toString(),
      role: (map['role'] ?? 'user').toString(),
    );
  }
}