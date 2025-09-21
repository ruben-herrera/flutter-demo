import 'package:app_demo/models/auth.dart';
import 'package:app_demo/presentation/blocs/product/product_cubit.dart';
import 'package:app_demo/repositories/auth_repository.dart';
import 'package:app_demo/services/auth_service.dart';
import 'package:app_demo/services/demo_service.dart';
import 'package:app_demo/services/navigation_service.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginFormState> {
  final AuthRepository authService;
  final BuildContext context; // Recibir el contexto

  LoginCubit({required this.context, AuthRepository? authService})
    : authService = authService ?? AuthRepository(),
      super(const LoginFormState());

  void onSubmit() async {
    if (state.username.isEmpty || state.password.isEmpty) {
      emit(
        state.copyWith(
          formStatus: FormStatus.failure,
          errorMessage: 'Por favor, complete todos los campos',
        ),
      );
      return;
    }

    // Emitir estado de carga
    emit(state.copyWith(formStatus: FormStatus.validating, errorMessage: null));

    try {
      final request = AuthRequest(
        username: state.username,
        password: state.password,
        expiresInMins: 30,
      );

      final response = await authService.login(request);

      // Guardar el token (aquí puedes usar SharedPreferences o otro storage)
      await authService.setAuthToken(response.accessToken);
      //await _saveToken(response.accessToken);

      // Emitir estado de éxito
      emit(state.copyWith(token: response.accessToken, errorMessage: null));
      context.go('/products');
    } catch (e) {
      throw Exception('AQUI $e');
    }
  }

  usernameChanged(value) {
    emit(state.copyWith(username: value));
  }

  passwordChanged(value) {
    emit(state.copyWith(password: value));
  }

  Future<void> _saveToken(String token) async {
    // Ejemplo usando SharedPreferences:
    // final prefs = await SharedPreferences.getInstance();
    // await prefs.setString('auth_token', token);

    // Por ahora solo imprimimos el token
    print('Token guardado: $token');

    // Aquí también podrías configurar tu interceptor
    // _setupInterceptor(token);
  }
}
