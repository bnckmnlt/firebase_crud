import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_crud/core/error/exception.dart';
import 'package:firebase_crud/core/error/failure.dart';
import 'package:firebase_crud/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:firebase_crud/features/auth/domain/repository/auth_repository.dart';
import 'package:fpdart/src/either.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;

  const AuthRepositoryImpl(this.remoteDataSource);

  @override
  Stream<User?> get authStateChanges => remoteDataSource.authStateChanges;

  @override
  Future<Either<Failure, User>> getCurrentUser() async {
    try {
      final user = await remoteDataSource.getCurrentUser();

      if (user == null) {
        return left(Failure("User is not logged in"));
      }

      return right(user);
    } on ServerException catch (e) {
      return left(Failure(e.message));
    }
  }

  @override
  Future<Either<Failure, User>> signupWithEmailPassword({
    required String name,
    required String email,
    required String password,
  }) async {
    return await _execAuth(
      () async => await remoteDataSource.signupWithEmailPassword(
        name: name,
        email: email,
        password: password,
      ),
    );
  }

  @override
  Future<Either<Failure, User>> loginWithEmailPassword({
    required String email,
    required String password,
  }) async {
    return _execAuth(
      () async => await remoteDataSource.loginWithEmailPassword(
        email: email,
        password: password,
      ),
    );
  }

  Future<Either<Failure, User>> _execAuth(Future<User> Function() fn) async {
    try {
      final user = await fn();

      return right(user);
    } on FirebaseAuthException catch (e) {
      String errorMessage = "Firebase authentication error has occurred";

      if (e.code == 'user-not-found') {
        errorMessage = 'No user found for that email';
      } else if (e.code == 'wrong-password') {
        errorMessage = 'Wrong password provided for that user';
      } else if (e.code == 'weak-password') {
        errorMessage = 'The password provided is too weak';
      } else if (e.code == 'email-already-in-use') {
        errorMessage = 'The account already exists for that email';
      }

      return left(Failure(errorMessage));
    } on ServerException catch (e) {
      return left(Failure(e.message));
    }
  }
}
