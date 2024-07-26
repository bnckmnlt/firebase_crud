import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_crud/core/common/cubits/app_user/app_user_cubit.dart';
import 'package:firebase_crud/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:firebase_crud/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:firebase_crud/features/auth/domain/repository/auth_repository.dart';
import 'package:firebase_crud/features/auth/domain/usecases/auth_state_changes.dart';
import 'package:firebase_crud/features/auth/domain/usecases/current_user.dart';
import 'package:firebase_crud/features/auth/domain/usecases/user_login.dart';
import 'package:firebase_crud/features/auth/domain/usecases/user_signup.dart';
import 'package:firebase_crud/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:get_it/get_it.dart';

final sl = GetIt.instance;

Future<void> initDependencies() async {
  _initAuth();

  final auth = FirebaseAuth.instance;

  sl.registerLazySingleton(() => auth);

  // Core
  sl.registerLazySingleton(() => AppUserCubit());
}

void _initAuth() {
  sl
    ..registerFactory<AuthRemoteDataSource>(
      () => FirebaseRemoteDataSourceImpl(
        sl(),
      ),
    )
    ..registerFactory<AuthRepository>(
      () => AuthRepositoryImpl(
        sl(),
      ),
    )
    ..registerFactory(
      () => UserSignup(
        sl(),
      ),
    )
    ..registerFactory(
      () => UserLogin(
        sl(),
      ),
    )
    ..registerFactory(
      () => AuthStateChanges(
        sl(),
      ),
    )
    ..registerFactory(
      () => CurrentUser(
        sl(),
      ),
    )
    ..registerLazySingleton(
      () => AuthBloc(
        userSignup: sl(),
        userLogin: sl(),
        appUserCubit: sl(),
        authStateChanges: sl(),
        currentUser: sl(),
      ),
    );
}
