import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_crud/core/error/failure.dart';
import 'package:firebase_crud/core/usecase/usecase.dart';
import 'package:firebase_crud/features/auth/domain/repository/auth_repository.dart';
import 'package:fpdart/src/either.dart';

class CurrentUser implements UseCase<User, NoParams> {
  final AuthRepository authRepository;

  const CurrentUser(this.authRepository);

  @override
  Future<Either<Failure, User>> call(NoParams params) async {
    return await authRepository.getCurrentUser();
  }
}
