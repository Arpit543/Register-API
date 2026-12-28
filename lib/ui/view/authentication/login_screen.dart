import 'package:bloc_api/core/service/shred_preferences.dart';
import 'package:bloc_api/core/service/validation.dart';
import 'package:bloc_api/ui/theme/app_theme.dart';
import 'package:bloc_api/ui/view/Notes/dash_board.dart';
import 'package:bloc_api/ui/view/authentication/register_screen.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/bloc/auth/forgot_password_bloc/forgot_password_bloc.dart';
import '../../../core/bloc/auth/login_bloc/login_screen_bloc.dart';
import '../../../core/service/urls.dart';
import '../../widget/common_button.dart';
import '../../widget/common_snackbar.dart';
import '../../widget/common_textfield.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _loginKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final forgotEmailController = TextEditingController();

  final ValueNotifier<bool> obscureTextPassword = ValueNotifier(true);
  String emailError = "";
  bool emailValid = true;
  bool passwordValid = true;
  String passwordError = "";

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    forgotEmailController.dispose();
    obscureTextPassword.dispose();
    super.dispose();
  }

  bool checkEmail() {
    if (emailController.text.trim().isEmpty) {
      emailError = 'Email is required';
      emailValid = false;
      setState(() {});
      return false;
    } else if (!isValidEmail(emailController.text.trim())) {
      emailError = 'Enter a valid email address';
      emailValid = false;
      setState(() {});
      return false;
    } else {
      emailError = '';
      emailValid = true;
      setState(() {});
      return true;
    }
  }

  bool checkPassword() {
    if (passwordController.text.isEmpty) {
      passwordError = "Please enter password";
      passwordValid = false;
      setState(() {});
      return false;
    } else {
      passwordError = '';
      passwordValid = true;
      setState(() {});
      return true;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 68,
                    height: 68,
                    decoration: BoxDecoration(
                      color: AppTheme.primary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Icon(
                      Icons.menu_book_rounded,
                      color: AppTheme.primary,
                      size: 34,
                    ),
                  ),
                ),
                const SizedBox(height: 28),
                const Text(
                  "Welcome Back",
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.w800,
                    color: AppTheme.textPrimary,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  "Sign in to access your notes and study materials.",
                  style: TextStyle(
                    fontSize: 15,
                    color: AppTheme.textSecondary,
                  ),
                ),
                const SizedBox(height: 32),
                _loginForm(),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: forgotPasswordSheet,
                    style: TextButton.styleFrom(
                      foregroundColor: AppTheme.primary,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 4, vertical: 8),
                    ),
                    child: const Text(
                      'Forgot Password?',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                BlocConsumer<LoginScreenBloc, LoginState>(
                  listener: (context, state) {
                    if (state is LoginSuccess) {
                      Preferences.setString(Preferences.token,
                          state.loginModel.data?.accessToken ?? "");
                      Preferences.setBool(Preferences.isLogin, true);
                      Preferences.setString(Preferences.userUuid,
                          state.loginModel.data?.uuid ?? "");
                      Preferences.setString(Preferences.streamUuid,
                          state.loginModel.data?.streamUuid ?? "");
                      Preferences.setString(Preferences.userName,
                          state.loginModel.data?.name ?? "");
                      Preferences.setString(
                          "email", state.loginModel.data?.email ?? "");
                      showSnackBar(
                          isError: false,
                          message: "Login Successfully.",
                          context: context);
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const DashboardScreen(),
                        ),
                        (route) => false,
                      );
                    } else if (state is LoginFailed) {
                      showSnackBar(
                          isError: true,
                          message: state.error,
                          context: context);
                    }
                  },
                  builder: (context, state) {
                    return CustomBtn(
                      loading: state is LoginLoading,
                      name: "Log In",
                      onTap: () {
                        final isEmailOk = checkEmail();
                        final isPasswordOk = checkPassword();
                        if (isEmailOk && isPasswordOk) {
                          BlocProvider.of<LoginScreenBloc>(context).add(
                            UserLoginEvent(
                              url: Urls.login,
                              body: {
                                "email": emailController.text.trim(),
                                "password": passwordController.text,
                              },
                            ),
                          );
                        }
                      },
                    );
                  },
                ),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "Don't have an account? ",
                      style: TextStyle(
                        fontSize: 14,
                        color: AppTheme.textSecondary,
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const RegisterScreen(),
                          ),
                        );
                      },
                      child: const Text(
                        "Sign Up",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.primary,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _loginForm() {
    return Form(
      key: _loginKey,
      child: Column(
        children: [
          CustomField(
            controller: emailController,
            label: "Email Address",
            hint: "you@example.com",
            prefixIcon: const Icon(Icons.email_outlined,
                color: AppTheme.textSecondary, size: 20),
            autofillHints: const [AutofillHints.email],
            error: emailValid ? null : emailError,
            onChanged: (value) {
              if (!emailValid) checkEmail();
            },
            keyboardType: TextInputType.emailAddress,
          ),
          ValueListenableBuilder(
            valueListenable: obscureTextPassword,
            builder: (context, value, child) {
              return CustomField(
                controller: passwordController,
                isBottomSpace: false,
                label: "Password",
                hint: "Enter your password",
                prefixIcon: const Icon(Icons.lock_outline,
                    color: AppTheme.textSecondary, size: 20),
                obscureText: value,
                error: passwordValid ? null : passwordError,
                suffixIcon: IconButton(
                  icon: Icon(
                    value
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined,
                    color: AppTheme.textSecondary,
                    size: 20,
                  ),
                  onPressed: () {
                    obscureTextPassword.value = !obscureTextPassword.value;
                  },
                ),
                onChanged: (value) {
                  if (!passwordValid) checkPassword();
                },
              );
            },
          ),
        ],
      ),
    );
  }

  void forgotPasswordSheet() {
    forgotEmailController.text = emailController.text.trim();
    showModalBottomSheet(
      isDismissible: true,
      useSafeArea: true,
      isScrollControlled: true,
      context: context,
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: EdgeInsets.only(
              left: 24,
              right: 24,
              top: 12,
              bottom: MediaQuery.of(context).viewInsets.bottom + 24,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: AppTheme.border,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Reset Password",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.textPrimary,
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.close_rounded,
                          color: AppTheme.textSecondary),
                    ),
                  ],
                ),
                const Text(
                  "Enter your registered email to receive password reset instructions.",
                  style: TextStyle(
                    fontSize: 14,
                    color: AppTheme.textSecondary,
                  ),
                ),
                const SizedBox(height: 20),
                CustomField(
                  controller: forgotEmailController,
                  label: "Email Address",
                  hint: "you@example.com",
                  prefixIcon: const Icon(Icons.email_outlined,
                      color: AppTheme.textSecondary, size: 20),
                  autofillHints: const [AutofillHints.email],
                  keyboardType: TextInputType.emailAddress,
                ),
                BlocConsumer<ForgotPasswordBloc, ForgotPasswordState>(
                  listener: (context, state) {
                    if (state is ForgotPasswordSuccess) {
                      showSnackBar(
                          context: context,
                          isError: false,
                          message: state.message);
                      Navigator.pop(context);
                    } else if (state is ForgotPasswordFailed) {
                      showSnackBar(
                          context: context, isError: true, message: state.error);
                    }
                  },
                  builder: (context, state) {
                    return CustomBtn(
                      loading: state is ForgotPasswordLoading,
                      name: "Send Reset Link",
                      onTap: () {
                        final email = forgotEmailController.text.trim();
                        if (email.isEmpty || !isValidEmail(email)) {
                          showSnackBar(
                            context: context,
                            isError: true,
                            message: "Please enter a valid email address",
                          );
                          return;
                        }
                        BlocProvider.of<ForgotPasswordBloc>(context).add(
                          UserForgotPasswordEvent(
                            url: Urls.resetPass,
                            body: {"email": email},
                          ),
                        );
                      },
                    );
                  },
                ),
                SizedBox(height: MediaQuery.of(context).viewInsets.bottom),
              ],
            ),
          ),
        );
      },
    );
  }
}
