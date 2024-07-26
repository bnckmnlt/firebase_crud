import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_crud/core/error/exception.dart';

abstract interface class AuthRemoteDataSource {
  User? get currentUser;

  Stream<User?> get authStateChanges;

  Future<User?> getCurrentUser();

  Future<User> signupWithEmailPassword({
    required String name,
    required String email,
    required String password,
  });

  Future<User> loginWithEmailPassword({
    required String email,
    required String password,
  });
}

class FirebaseRemoteDataSourceImpl implements AuthRemoteDataSource {
  final FirebaseAuth auth;

  const FirebaseRemoteDataSourceImpl(this.auth);

  @override
  User? get currentUser => auth.currentUser;

  @override
  Stream<User?> get authStateChanges => auth.authStateChanges();

  @override
  Future<User?> getCurrentUser() async {
    try {
      if (currentUser != null) {
        return currentUser;
      }

      return null;
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<User> signupWithEmailPassword({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final response = await auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      if (response.user == null) {
        throw const ServerException("User is null");
      }

      return response.user!;
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<User> loginWithEmailPassword({
    required String email,
    required String password,
  }) async {
    try {
      final response = await auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      return response.user!;
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
}
