import 'package:app_demo/models/products.dart';
import 'package:app_demo/providers/products_provider.dart';
import 'package:app_demo/providers/user_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:app_demo/models/user.dart';

class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ProductProvider>().loadProducts();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lista de productos'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => context.read<ProductProvider>().loadProducts(),
          ),
        ],
      ),
      body: Consumer<ProductProvider>(
        builder: (context, productProvider, child) {
          if (productProvider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (productProvider.error != null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Error: ${productProvider.error}'),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () => productProvider.loadProducts(),
                    child: const Text('Reintentar'),
                  ),
                ],
              ),
            );
          }

          if (productProvider.products.isEmpty) {
            return const Center(child: Text('No hay usuarios'));
          }

          return ListView.builder(
            itemCount: productProvider.products.length,
            itemBuilder: (context, index) {
              final product = productProvider.products[index];
              return ListTile(
                leading: CircleAvatar(
                  child: Text(product.id.toString()),
                ),
                title: Text(product.title),
                trailing: IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: () =>  _deleteProduct(context, product.id),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _addProduct(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _addProduct(BuildContext context) {
    // Ejemplo de cómo agregar un usuario
    final newProduct = Product(
      id: 0, // El ID será generado por el servidor
      title: 'Nuevo Producto',
      description: 'Descripción del producto',
      category: 'category',
      brand: 'brand',
      sku: 'sku',
      thumbnail: 'thumbnail',
      rating: 3.2,
      price: 13.2,
    );

    context.read<ProductProvider>().addProduct(newProduct);
    //context.read<ProductProvider>().addUser(newUser);
  }

  void _deleteProduct(BuildContext context, int id) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Eliminar producto'),
        content: const Text('¿Estás seguro de que quieres eliminar este producto?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () {
              // Aquí implementarías la eliminación
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Producto eliminado')),
              );
            },
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );
  }
}