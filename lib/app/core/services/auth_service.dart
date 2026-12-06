import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';

class AuthFailure implements Exception {
  final String message;
  AuthFailure(this.message);
  @override
  String toString() => message;
}

class AuthService extends GetxService {
  static AuthService get to => Get.find<AuthService>();

  final FirebaseAuth _auth = FirebaseAuth.instance;

  /// Status login reaktif (.obs) sesuai blueprint bootcamp.
  final Rxn<User> userRx = Rxn<User>();

  @override
  void onInit() {
    super.onInit();
    userRx.value = _auth.currentUser;
    _auth.authStateChanges().listen((u) => userRx.value = u);
  }

  User? get user => userRx.value ?? _auth.currentUser;
  bool get isLoggedIn => user != null;
  String get userEmail => user?.email ?? '-';
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  Future<void> register(
      {required String email, required String password}) async {
    try {
      await _auth.createUserWithEmailAndPassword(
          email: email, password: password);
    } on FirebaseAuthException catch (e) {
      throw AuthFailure(_msg(e.code));
    }
  }

  Future<void> login({required String email, required String password}) async {
    try {
      await _auth.signInWithEmailAndPassword(email: email, password: password);
    } on FirebaseAuthException catch (e) {
      throw AuthFailure(_msg(e.code));
    }
  }

  Future<void> logout() => _auth.signOut();

  String _msg(String code) {
    switch (code) {
      case 'email-already-in-use':
        return 'Email sudah terdaftar, silakan masuk.';
      case 'invalid-email':
        return 'Format email tidak valid.';
      case 'weak-password':
        return 'Sandi minimal 6 karakter.';
      case 'user-not-found':
        return 'Akun tidak ditemukan.';
      case 'wrong-password':
      case 'invalid-credential':
        return 'Email atau sandi salah.';
      case 'too-many-requests':
        return 'Terlalu banyak percobaan. Coba lagi sebentar lagi.';
      case 'network-request-failed':
        return 'Periksa koneksi internetmu.';
      default:
        return 'Terjadi kesalahan ($code).';
    }
  }
}
