import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_crud/features/auth/domain/repository/auth_repository.dart';

class AuthStateChanges {
  final AuthRepository authRepository;

  const AuthStateChanges(this.authRepository);

  Stream<User?> call() => authRepository.authStateChanges;
}
