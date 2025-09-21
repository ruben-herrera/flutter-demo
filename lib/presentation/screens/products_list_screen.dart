import 'package:app_demo/models/products.dart';
import 'package:app_demo/providers/products_provider.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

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
        leading: IconButton(onPressed: () => context.go('/'), icon: Icon(Icons.arrow_back)),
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
              return Padding(
                padding: const EdgeInsets.fromLTRB(10, 5, 10, 10),
                child: _ProductCard(product),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.go('/products/add'),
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
        content: const Text(
          '¿Estás seguro de que quieres eliminar este producto?',
        ),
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

class _ProductCard extends StatelessWidget {
  final Product _product;
  const _ProductCard(this._product);

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Card(
        elevation: 10,
        child: Column(
          children: [
            Align(
              alignment: Alignment.center,
              child: Column(
                children: [
                  Text(_product.title, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Image.network(_product.thumbnail,
                        height: 120,
                        fit: BoxFit.cover),
                      Column(
                        children: [
                          SizedBox(height: 10),
                          Text(_product.brand),
                          Text('\$usd ${_product.price.toString()}')
                        ],
                      ),
                    ],
                  ),
                  Padding(
                    padding: EdgeInsets.all(10),
                    child: Text(_product.description, style: TextStyle(fontSize: 12),)
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton(onPressed: () => context.go('/product/${_product.id}'), icon: Icon(Icons.pageview)),
                      IconButton(onPressed: (){}, icon: Icon(Icons.delete))
                    ],
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
