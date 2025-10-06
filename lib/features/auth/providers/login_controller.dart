import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'login_controller.g.dart';

@riverpod
class LoginController extends _$LoginController {
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  LoginState build() => const LoginState();

  void togglePasswordVisibility() {
    state = state.copyWith(isPasswordVisible: !state.isPasswordVisible);
  }

  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) return 'Informe seu e-mail';
    if (!value.contains('@')) return 'E-mail inválido';
    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) return 'Informe sua senha';
    if (value.length < 6) return 'A senha deve ter ao menos 6 caracteres';
    return null;
  }

  void login(BuildContext context) {
    if (formKey.currentState?.validate() ?? false) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Login bem-sucedido!')),
      );
      goToHome(context);
    }
  }

  void goToHome(BuildContext context) {
    context.go('/home');
  }
}

class LoginState {
  final bool isPasswordVisible;
  const LoginState({this.isPasswordVisible = false});

  LoginState copyWith({bool? isPasswordVisible}) =>
      LoginState(isPasswordVisible: isPasswordVisible ?? this.isPasswordVisible);
}
