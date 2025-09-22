import 'package:app_demo/presentation/blocs/login/login_cubit.dart';
import 'package:app_demo/widgets/inputs/custom_form_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocProvider(
        create: (context) => LoginCubit(context: context),
        child: Center(child: const _LoginForm()),
      ),
    );
  }
}

class _LoginForm extends StatefulWidget {
  const _LoginForm();

  @override
  State<_LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<_LoginForm> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  String username = '';
  String password = '';

  @override
  Widget build(BuildContext context) {
    final loginCubit = context.watch<LoginCubit>();
    return Form(
      key: _formKey,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          FlutterLogo(size: 180),
          SizedBox(height: 80),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: CustomFormField(
              label: 'Usuario',
              prefixIcon: Icon(Icons.person_2_outlined),
              onChanged: (value) {
                loginCubit.usernameChanged(value);
                _formKey.currentState?.validate();
              },
              validator: (value) {
                if (value == null || value.isEmpty) return 'Campos obligatorio';
                if (value.trim().isEmpty) return 'Campos obligatorio';
                if (value.length < 6) return 'Códido mínimo de 6 caracteres';
                return null;
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: CustomFormField(
              label: 'Clave',
              obscureText: true,
              prefixIcon: Icon(Icons.key_sharp),
              onChanged: (value) {
                loginCubit.passwordChanged(value);
                _formKey.currentState?.validate();
              },
              validator: (value) {
                if (value == null || value.isEmpty) return 'Campos obligatorio';
                if (value.trim().isEmpty) return 'Campos obligatorio';
                if (value.length < 6) return 'Códido mínimo de 6 caracteres';
                return null;
              },
            ),
          ),
          const SizedBox(height: 20),
          FilledButton.tonalIcon(
            onPressed: () {
              final isValid = _formKey.currentState!.validate();
              if (!isValid) return;
              loginCubit.onSubmit();
            },
            icon: Icon(Icons.save),
            label: Text('Ingresar'),
          ),
        ],
      ),
    );
  }
}
