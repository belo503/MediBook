
import 'package:firebase_auth/firebase_auth.dart' as fb;
import '../contract/services.dart';

class FirebaseAuthService implements AuthService {
  FirebaseAuthService({fb.FirebaseAuth? auth}) : _providedAuth = auth;

  final fb.FirebaseAuth? _providedAuth;
  fb.FirebaseAuth get _auth => _providedAuth ?? fb.FirebaseAuth.instance;

  @override
  String? get currentEmail {
    try {
      return _auth.currentUser?.email;
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> signIn(String email, String password) async {
    try {
      await _auth.signInWithEmailAndPassword(email: email, password: password);
    } on fb.FirebaseAuthException catch (e) {
      throw AuthFailure(e.message ?? e.code);
    } catch (e) {
      throw AuthFailure(e.toString());
    }
  }

  @override
  Future<void> register(String email, String password) async {
    try {
      await _auth.createUserWithEmailAndPassword(email: email, password: password);
    } on fb.FirebaseAuthException catch (e) {
      throw AuthFailure(e.message ?? e.code);
    } catch (e) {
      throw AuthFailure(e.toString());
    }
  }

  @override
  Future<void> signOut() async {
    try {
      await _auth.signOut();
    } catch (_) {}
  }
}
