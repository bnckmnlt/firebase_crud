import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crud/core/common/cubits/app_user/app_user_cubit.dart';
import 'package:firebase_crud/core/theme/theme.dart';
import 'package:firebase_crud/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:firebase_crud/features/auth/presentation/pages/login_page.dart';
import 'package:firebase_crud/features/dashboard/presentation/pages/dashboard_layout_page.dart';
import 'package:firebase_crud/firebase_options.dart';
import 'package:firebase_crud/init_dependencies.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await initDependencies();

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => sl<AppUserCubit>(),
        ),
        BlocProvider(
          create: (_) => sl<AuthBloc>(),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatefulWidget {
  @override
  State<MyApp> createState() => _MyAppState();

  const MyApp({super.key});
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();
    context.read<AuthBloc>().add(AuthCurrentUser());
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Firebase CRUD',
      theme: AppTheme.lightThemeMode(),
      darkTheme: AppTheme.darkThemeMode(),
      home: BlocSelector<AppUserCubit, AppUserState, bool>(
        selector: (state) {
          return state is AppUserLoggedIn;
        },
        builder: (context, userLoggedIn) {
          if (userLoggedIn) {
            return const DashboardLayoutPage();
          }
          return const LoginPage();
        },
      ),
    );
  }
}
