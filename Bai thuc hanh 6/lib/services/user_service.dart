import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_database/firebase_database.dart';
import '../models/user_model.dart';

const String kRtdbUrl =
    'https://bai-thuc-hanh-6-dthu-default-rtdb.asia-southeast1.firebasedatabase.app';

class UserService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  DatabaseReference get _usersRef => FirebaseDatabase.instanceFor(
    app: Firebase.app(),
    databaseURL: kRtdbUrl,
  ).ref('users');

  Stream<User?> get authStateChanges => _auth.authStateChanges();
  User? get currentAuthUser => _auth.currentUser;

  Future<AppUser> register({
    required String email,
    required String password,
    required String fullName,
    String role = 'user',
  }) async {
    final cred = await _auth.createUserWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
    final uid = cred.user!.uid;
    final appUser = AppUser(
      uid: uid,
      email: email.trim(),
      fullName: fullName.trim(),
      role: role,
    );
    await _usersRef.child(uid).set(appUser.toMap());
    return appUser;
  }

  Future<void> login({required String email, required String password}) async {
    await _auth.signInWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
  }

  Future<void> logout() => _auth.signOut();

  Stream<AppUser?> watchUser(String uid) {
    return _usersRef.child(uid).onValue.map((event) {
      final raw = event.snapshot.value;
      if (raw is! Map) return null;
      return AppUser.fromMap(uid, raw);
    });
  }

  Stream<List<AppUser>> watchAllUsers() {
    return _usersRef.onValue.map((event) {
      final raw = event.snapshot.value;
      if (raw is! Map) return [];
      final list = <AppUser>[];
      raw.forEach((key, value) {
        if (value is Map) {
          list.add(AppUser.fromMap(key.toString(), value));
        }
      });
      return list;
    });
  }

  Future<void> updateRole(String uid, String role) async {
    await _usersRef.child(uid).update({'role': role});
  }

  Future<void> deleteUserRecord(String uid) async {
    await _usersRef.child(uid).remove();
  }
}