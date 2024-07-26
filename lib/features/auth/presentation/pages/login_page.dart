import 'package:firebase_crud/core/common/widgets/app_button.dart';
import 'package:firebase_crud/core/common/widgets/loader.dart';
import 'package:firebase_crud/core/utils/show_snackbar.dart';
import 'package:firebase_crud/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:firebase_crud/features/auth/presentation/pages/signup_page.dart';
import 'package:firebase_crud/features/auth/presentation/widgets/authfield.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginPage extends StatefulWidget {
  static route() => MaterialPageRoute(builder: (context) => LoginPage());

  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height -
        (MediaQuery.of(context).padding.top + kToolbarHeight);
    final w = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(),
      body: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthFailure) {
            return context.showErrorSnackBar(message: state.message);
          }
        },
        builder: (context, state) {
          if (state is AuthLoading) {
            return const Center(child: Loader());
          }

          return SizedBox(
            height: h,
            width: w,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Center(
                  child: Form(
                key: _formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          ShaderMask(
                            blendMode: BlendMode.srcIn,
                            shaderCallback: (bounds) => LinearGradient(colors: [
                              Colors.lightBlue.shade400,
                              Colors.lightBlueAccent.shade700,
                              Colors.blueAccent,
                            ]).createShader(
                              Rect.fromLTWH(0, 0, bounds.width, bounds.height),
                            ),
                            child: Text(
                              "INCUBE",
                              style: TextStyle(
                                color: Theme.of(context).colorScheme.tertiary,
                                fontSize: 38,
                                fontWeight: FontWeight.w900,
                                letterSpacing: -0.4,
                              ),
                            ),
                          ),
                          const SizedBox(height: 6.2),
                          Text(
                            "Enter your credentials to login to your account",
                            style: TextStyle(
                              color: Theme.of(context).colorScheme.surfaceDim,
                              fontSize: 16,
                              letterSpacing: -0.4,
                            ),
                          ),
                          const SizedBox(height: 32),
                          AuthField(
                            controller: _emailController,
                            label: "Email address",
                            hintText: "Enter email address",
                          ),
                          const SizedBox(height: 16),
                          AuthField(
                            controller: _passwordController,
                            label: "Password",
                            hintText: "Enter password",
                            isObscureText: true,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            "Forgot your password?",
                            style: TextStyle(
                              color: Theme.of(context).colorScheme.tertiary,
                              fontWeight: FontWeight.w500,
                              letterSpacing: -0.4,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: Column(
                        children: [
                          const SizedBox(height: 64),
                          Align(
                            alignment: Alignment.center,
                            child: GestureDetector(
                              onTap: () {
                                Navigator.pushAndRemoveUntil(context,
                                    SignupPage.route(), (context) => false);
                              },
                              child: RichText(
                                text: TextSpan(
                                  children: [
                                    TextSpan(
                                      text: "Didn't have an account?",
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleLarge!
                                          .copyWith(
                                            fontSize: 14,
                                            letterSpacing: -0.4,
                                          ),
                                    ),
                                    TextSpan(
                                      text: "\tSign up",
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleLarge!
                                          .copyWith(
                                            color: Theme.of(context)
                                                .colorScheme
                                                .tertiary,
                                            fontSize: 14,
                                            fontWeight: FontWeight.w600,
                                            letterSpacing: -0.4,
                                          ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 32),
                          AppButton(
                            onPressed: () {
                              if (_formKey.currentState!.validate()) {
                                context.read<AuthBloc>().add(AuthLogin(
                                      email: _emailController.text.trim(),
                                      password: _passwordController.text.trim(),
                                    ));
                              }
                            },
                            buttonLabel: "Continue",
                            size: 50,
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              )),
            ),
          );
        },
      ),
    );
  }
}
