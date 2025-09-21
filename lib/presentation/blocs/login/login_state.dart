part of 'login_cubit.dart';

class LoginFormState extends Equatable {
  final FormStatus formStatus;
  final String username;
  final String password;
  final String? errorMessage;
  final String? token;

  const LoginFormState({
    this.formStatus = FormStatus.invalid, 
    this.username = '', 
    this.password = '',
    this.errorMessage,
    this.token
  });

  LoginFormState copyWith({
    FormStatus? formStatus,
    String? username,
    String? password,
    String? errorMessage,
    String? token
  }) => LoginFormState(
    formStatus: formStatus ?? this.formStatus,
    username: username ?? this.username,
    password: password ?? this.password,
    errorMessage: errorMessage ?? this.errorMessage,
    token: token ?? this.token
  );

  @override
  List<Object?> get props => [
    username,
    password,
    formStatus,
    errorMessage,
    token,
  ];
}

