import 'package:app_demo/presentation/blocs/product/product_cubit.dart';
import 'package:app_demo/widgets/inputs/custom_form_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class AddProductScreen extends StatelessWidget {
  const AddProductScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ingresar nuevo producto'),
        leading: IconButton(onPressed: () => context.go('/products'), icon: Icon(Icons.arrow_back)),
        centerTitle: true,
      ),
      body: BlocProvider(
        create: (context) => ProductCubit(),
        child: Center(child: const _ProductForm()),
      ),
      /*floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Container(
        height: 30,
        margin: const EdgeInsets.all(10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () => context.go('/products'),
              child: const Center(child: Text('Agregar')),
            ),
            ElevatedButton(
              onPressed: () => context.go('/products'),
              child: const Center(child: Text('Cancelar')),
            ),
          ],
        ),
      ),*/
    );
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
    final productCubit = context.watch<ProductCubit>();
    return Form(
      key: _formKey,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            CustomFormField(
              label: 'SKU',
              prefixIcon: Icon(Icons.key),
              onChanged: (value) {
                productCubit.skuChanged(value);
                _formKey.currentState?.validate();
              },
              validator: (value) {
                if (value == null || value.isEmpty) return 'Campos obligatorio';
                if (value.trim().isEmpty) return 'Campos obligatorio';
                if (value.length < 6) return 'Códido mínimo de 6 caracteres';
                return null;
              },
            ),
            SizedBox(height: 20),
            CustomFormField(
              label: 'Nombre',
              prefixIcon: Icon(Icons.title),
              onChanged: (value) {
                productCubit.nameChanged(value);
                _formKey.currentState?.validate();
              },
              validator: (value) {
                if (value == null || value.isEmpty) return 'Campos obligatorio';
                if (value.trim().isEmpty) return 'Campos obligatorio';
                if (value.length < 6) return 'Códido mínimo de 6 caracteres';
                return null;
              },
            ),
            SizedBox(height: 20),
            CustomFormField(
              label: 'Precio',
              prefixIcon: Icon(Icons.attach_money),
              onChanged: (value) {
                productCubit.priceChanged(value);
                _formKey.currentState?.validate();
              },
              validator: (value) {
                if (value == null || value.isEmpty) return 'Campos obligatorio';
                if (value.trim().isEmpty) return 'Campos obligatorio';
                double realPrice = double.parse(value);
                if (realPrice < 0) return 'El precio no es correcto';
                return null;
              },
            ),
            SizedBox(height: 20),
            CustomFormField(
              label: 'URL Imagen',
              prefixIcon: Icon(Icons.link),
              onChanged: (value) {
                productCubit.imageChanged(value);
                _formKey.currentState?.validate();
              },
              validator: (value) {
                if (value == null || value.isEmpty) return 'Campos obligatorio';
                if (value.trim().isEmpty) return 'Campos obligatorio';
                if (value.length < 6) return 'Códido mínimo de 6 caracteres';
                return null;
              },
            ),
            SizedBox(height: 20),
            CustomFormField(
              label: 'Desripción',
              keyboardType: TextInputType.multiline,
              prefixIcon: Icon(Icons.more_horiz_outlined),
              onChanged: (value) {
                productCubit.descriptionChanged(value);
                _formKey.currentState?.validate();
              },
              validator: (value) {
                if (value == null || value.isEmpty) return 'Campos obligatorio';
                if (value.trim().isEmpty) return 'Campos obligatorio';
                if (value.length < 6) return 'Códido mínimo de 6 caracteres';
                return null;
              },
            ),
            SizedBox(height: 60),
            FilledButton.tonalIcon(
              onPressed: () {
                final isValid = _formKey.currentState!.validate();
                if (!isValid) return;
                productCubit.onSubmit();
              },
              icon: Icon(Icons.save),
              label: Text('Login'),
            ),
          ],
        ),
      ),
    );
  }
}
