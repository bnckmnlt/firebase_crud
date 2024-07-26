import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_crud/core/error/failure.dart';
import 'package:fpdart/fpdart.dart';

abstract interface class AuthRepository {
  Stream<User?> get authStateChanges;

  Future<Either<Failure, User>> getCurrentUser();

  Future<Either<Failure, User>> signupWithEmailPassword({
    required String name,
    required String email,
    required String password,
  });

  Future<Either<Failure, User>> loginWithEmailPassword({
    required String email,
    required String password,
  });
}
