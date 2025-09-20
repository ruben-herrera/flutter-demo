import 'package:app_demo/widgets/inputs/custom_form_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class LoginScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: const _LoginForm()));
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
    return Form(
      key: _formKey,
      child: Column(
        children: [
          CustomFormField(
            label: 'Usuario',
            prefixIcon: Icon(Icons.person_2_outlined),
            onChanged: (value) => username = value,
          ),
          SizedBox(height: 20),
          CustomFormField(
            label: 'Clave',
            obscureText: true,
            prefixIcon: Icon(Icons.key_sharp),
            onChanged: (value) => password = value,
          ),
          const SizedBox(height: 20),
          FilledButton.tonalIcon(
            onPressed: () {
              print('Ingresa a las acciones del');
              final isValid = _formKey.currentState!.validate();
              if (!isValid) return;

              print('$username, $password');
            },
            icon: Icon(Icons.save),
            label: Text('Login'),
          ),
        ],
      ),
    );
  }
}
