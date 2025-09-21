import 'package:app_demo/presentation/blocs/product/product_cubit.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginFormState> {
  LoginCubit() : super(const LoginFormState());

  void onSubmit() {
    print('Ingresa al submit');
  }

  usernameChanged(value) {
    emit(state.copyWith(username: value));
  }

  passwordChanged(value) {
    emit(state.copyWith(password: value));
  }
}
