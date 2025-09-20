import 'package:app_demo/widgets/inputs/custom_form_field.dart';
import 'package:flutter/material.dart';

class AddProductScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: const _ProductForm()));
  }
}

class _ProductForm extends StatefulWidget {
  const _ProductForm();

  @override
  State<_ProductForm> createState() => _ProductFormState();
}

class _ProductFormState extends State<_ProductForm> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  String sku = '';
  String name = '';
  String description = '';
  String price = '';
  String image = '';

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(children: [
        CustomFormField(
            label: 'SKU',
            prefixIcon: Icon(Icons.person_2_outlined),
            onChanged: (value) => sku = value,
        ),
        SizedBox(height: 20),
        CustomFormField(
            label: 'Nombre',
            prefixIcon: Icon(Icons.person_2_outlined),
            onChanged: (value) => name = value,
        ),
        SizedBox(height: 20),
        CustomFormField(
            label: 'Desripción',
            prefixIcon: Icon(Icons.person_2_outlined),
            onChanged: (value) => description = value,
        ),
        SizedBox(height: 20),
        CustomFormField(
            label: 'Precio',
            prefixIcon: Icon(Icons.person_2_outlined),
            onChanged: (value) => price = value,
        ),
        SizedBox(height: 20),
        CustomFormField(
            label: 'URL Imagen',
            prefixIcon: Icon(Icons.person_2_outlined),
            onChanged: (value) => image = value,
        ),
        SizedBox(height: 20),
        FilledButton.tonalIcon(
          onPressed: () {
            print('Ingresa a las acciones del');
            final isValid = _formKey.currentState!.validate();
            if (!isValid) return;

            print('$sku');
          },
          icon: Icon(Icons.save),
          label: Text('Login'),
        ),

      ],
      ),
    );
  }
}