import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AuthService {
  static final AuthService _instance = AuthService._internal();
  factory AuthService() => _instance;
  AuthService._internal();

  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Stream<User?> get authStateChanges => _auth.authStateChanges();
  User? get currentUser => _auth.currentUser;

  /// Register with email and password
  Future<UserCredential> signup(
    String email,
    String password,
    String name,
  ) async {
    try {
      final credential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      // Save user profile to Firestore
      await _firestore.collection('users').doc(credential.user!.uid).set({
        'name': name,
        'email': email,
        'createdAt': DateTime.now(),
        'darkMode': false,
        'soundEnabled': true,
        'vibrationEnabled': true,
        'locale': 'fr',
      });

      return credential;
    } on FirebaseAuthException {
      rethrow;
    }
  }

  /// Login with email and password
  Future<UserCredential> login(String email, String password) async {
    try {
      return await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
    } on FirebaseAuthException {
      rethrow;
    }
  }

  /// Logout
  Future<void> logout() async {
    await _auth.signOut();
  }

  /// Get user settings from Firestore
  Future<Map<String, dynamic>> getUserSettings() async {
    if (currentUser == null) return {};
    final doc = await _firestore
        .collection('users')
        .doc(currentUser!.uid)
        .get();
    return doc.data() ?? {};
  }

  /// Update user settings in Firestore
  Future<void> updateUserSettings(Map<String, dynamic> settings) async {
    if (currentUser == null) return;
    await _firestore.collection('users').doc(currentUser!.uid).update(settings);
  }
}
