import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_crud/core/common/cubits/app_user/app_user_cubit.dart';
import 'package:firebase_crud/core/usecase/usecase.dart';
import 'package:firebase_crud/features/auth/domain/usecases/auth_state_changes.dart';
import 'package:firebase_crud/features/auth/domain/usecases/current_user.dart';
import 'package:firebase_crud/features/auth/domain/usecases/user_login.dart';
import 'package:firebase_crud/features/auth/domain/usecases/user_signup.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final UserSignup _userSignup;
  final UserLogin _userLogin;
  final AppUserCubit _appUserCubit;
  final AuthStateChanges _authStateChanges;
  final CurrentUser _currentUser;

  AuthBloc({
    required UserSignup userSignup,
    required UserLogin userLogin,
    required AppUserCubit appUserCubit,
    required AuthStateChanges authStateChanges,
    required CurrentUser currentUser,
  })  : _userSignup = userSignup,
        _userLogin = userLogin,
        _appUserCubit = appUserCubit,
        _authStateChanges = authStateChanges,
        _currentUser = currentUser,
        super(AuthInitial()) {
    on<AuthEvent>((_, emit) => emit(AuthLoading()));
    on<AuthSignup>(_onAuthSignup);
    on<AuthLogin>(_onAuthLogin);
    on<AuthCurrentUser>(_onAuthCurrentUser);
  }

  void _onAuthSignup(AuthSignup event, Emitter<AuthState> emit) async {
    final res = await _userSignup(
      UserSignupParams(
        name: event.name,
        email: event.email,
        password: event.password,
      ),
    );

    res.fold(
      (failure) => emit(AuthFailure(failure.message)),
      (user) => _onEmitAuthSuccess(user, emit),
    );
  }

  void _onAuthLogin(AuthLogin event, Emitter<AuthState> emit) async {
    final res = await _userLogin(
      UserLoginParams(
        email: event.email,
        password: event.password,
      ),
    );

    res.fold(
      (failure) => emit(AuthFailure(failure.message)),
      (user) => _onEmitAuthSuccess(user, emit),
    );
  }

  void _onAuthCurrentUser(
      AuthCurrentUser event, Emitter<AuthState> emit) async {
    final res = await _currentUser(NoParams());

    res.fold(
      (failure) => emit(AuthFailure(failure.message)),
      (user) => _onEmitAuthSuccess(user, emit),
    );
  }

  void _onEmitAuthSuccess(User user, Emitter<AuthState> emit) {
    _authStateChanges();
    _appUserCubit.updateUser(user);
    emit(AuthSuccess(user));
  }
}
