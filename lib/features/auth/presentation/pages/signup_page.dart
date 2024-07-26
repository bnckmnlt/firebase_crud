import 'package:firebase_crud/core/common/widgets/app_button.dart';
import 'package:firebase_crud/core/common/widgets/loader.dart';
import 'package:firebase_crud/core/utils/show_snackbar.dart';
import 'package:firebase_crud/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:firebase_crud/features/auth/presentation/pages/login_page.dart';
import 'package:firebase_crud/features/auth/presentation/widgets/authfield.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignupPage extends StatefulWidget {
  static route() => MaterialPageRoute(builder: (context) => SignupPage());

  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final TextEditingController _firstnameController = TextEditingController();
  final TextEditingController _lastnameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter an email';
    }

    String pattern = r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$';
    RegExp regex = RegExp(pattern);

    if (!regex.hasMatch(value)) {
      return 'Enter a valid email address';
    }

    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter a password';
    }
    if (value.length < 8) {
      return 'Password must be at least 8 characters long';
    }
    if (!RegExp(r'[A-Z]').hasMatch(value)) {
      return 'Password must contain at least one uppercase letter';
    }
    if (!RegExp(r'[a-z]').hasMatch(value)) {
      return 'Password must contain at least one lowercase letter';
    }
    if (!RegExp(r'[0-9]').hasMatch(value)) {
      return 'Password must contain at least one number';
    }
    if (!RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(value)) {
      return 'Password must contain at least one special character';
    }
    return null;
  }

  @override
  void dispose() {
    _firstnameController.dispose();
    _lastnameController.dispose();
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
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pushAndRemoveUntil(
                context, LoginPage.route(), (context) => false);
          },
          icon: const Icon(Icons.arrow_back_rounded),
        ),
      ),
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
                      Column(
                        children: [
                          const SizedBox(height: 12),
                          Align(
                            alignment: Alignment.centerLeft,
                            child: RichText(
                              text: TextSpan(
                                children: [
                                  TextSpan(
                                    text: "Create an",
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleLarge!
                                        .copyWith(
                                          fontSize: 48,
                                          fontWeight: FontWeight.w700,
                                        ),
                                  ),
                                  TextSpan(
                                    text: "\naccount",
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleLarge!
                                        .copyWith(
                                          color: Theme.of(context)
                                              .colorScheme
                                              .tertiary,
                                          height: 0.5,
                                          fontSize: 48,
                                          fontWeight: FontWeight.w700,
                                        ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 38),
                          AuthField(
                            controller: _firstnameController,
                            label: "First name",
                            hintText: "Enter first name",
                          ),
                          const SizedBox(height: 16),
                          AuthField(
                            controller: _lastnameController,
                            label: "Last name",
                            hintText: "Enter last name",
                          ),
                          const SizedBox(height: 16),
                          AuthField(
                            controller: _emailController,
                            validator: validateEmail,
                            label: "Email address",
                            hintText: "Enter email address",
                          ),
                          const SizedBox(height: 16),
                          AuthField(
                            controller: _passwordController,
                            validator: validatePassword,
                            label: "Password",
                            hintText: "Enter password",
                            isObscureText: true,
                          ),
                          const SizedBox(height: 16),
                        ],
                      ),
                      Align(
                        alignment: Alignment.bottomCenter,
                        child: Column(
                          children: [
                            AppButton(
                              onPressed: () {
                                if (_formKey.currentState!.validate()) {
                                  context.read<AuthBloc>().add(AuthSignup(
                                        name:
                                            '$_firstnameController $_lastnameController'
                                                .trim(),
                                        email: _emailController.text,
                                        password:
                                            _passwordController.text.trim(),
                                      ));
                                }
                              },
                              buttonLabel: "Sign up",
                              size: 50,
                            ),
                            const SizedBox(height: 12),
                            GestureDetector(
                              onTap: () {
                                Navigator.pushAndRemoveUntil(context,
                                    LoginPage.route(), (context) => false);
                              },
                              child: Text(
                                "Already have an account?",
                                style: TextStyle(
                                  color: Theme.of(context).colorScheme.tertiary,
                                  letterSpacing: -0.4,
                                ),
                              ),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
