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
  final ScrollController _scrollController = ScrollController();
  final double _scrollThreshold = 100.0;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ProductProvider>().loadProducts();
    });
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.position.pixels;
    
    if (maxScroll - currentScroll <= _scrollThreshold) {
      _loadMoreProducts();
    }
  }

  void _loadMoreProducts() {
    final provider = context.read<ProductProvider>();
    if (!provider.isLoadingMore && provider.hasMore) {
      provider.loadMoreProducts();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => context.go('/'),
          icon: Icon(Icons.arrow_back),
        ),
        title: const Text('Lista de productos'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => {
              context.read<ProductProvider>().loadProducts(),
              context.read<ProductProvider>().loadProducts()
            },
          ),
        ],
      ),
      body: Consumer<ProductProvider>(
        builder: (context, productProvider, child) {
          if (productProvider.isLoading && productProvider.products.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          if (productProvider.error != null && productProvider.products.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Error: ${productProvider.error}'),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      productProvider.resetPagination();
                      productProvider.loadProducts();
                    },
                    child: const Text('Reintentar'),
                  ),
                ],
              ),
            );
          }

          if (productProvider.products.isEmpty) {
            return const Center(child: Text('No hay usuarios'));
          }

          return Center(
            child: Container(
              constraints: const BoxConstraints(maxWidth: 400),
              child: ListView.builder(
                controller: _scrollController,
                itemCount: productProvider.hasMore 
                    ? productProvider.products.length + 1 
                    : productProvider.products.length,
                itemBuilder: (context, index) {
                  if (index >= productProvider.products.length) {
                    return _buildLoadingIndicator(productProvider);
                  }
                  final product = productProvider.products[index];
                  return Container(
                    height: 136,
                    margin: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8.0,
                    ),
                    decoration: BoxDecoration(
                      border: Border.all(color: const Color(0xFFE0E0E0)),
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                    padding: const EdgeInsets.all(8),
                    child: _ProductCard(product),
                  );
                },
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.go('/products/add'),
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildLoadingIndicator(ProductProvider productProvider) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Center(
        child: productProvider.isLoadingMore 
            ? const Column(
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 8),
                  Text('Cargando más productos...'),
                ],
              )
            : productProvider.hasMore 
                ? ElevatedButton(
                    onPressed: () => _loadMoreProducts(),
                    child: const Text('Cargar más productos'),
                  )
                : const Padding(
                    padding: EdgeInsets.all(16.0),
                    child: Text('No hay más productos'),
                  ),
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
    return Row(
      children: [
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _product.title,
                style: const TextStyle(fontWeight: FontWeight.bold),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 8),
              Text(
                '${_product.description}  \$usd${_product.price}',
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
        GestureDetector(
          onTap: () {
            context.go('/product/${_product.id}');
          },
          child: Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              color: Colors.grey,
              borderRadius: BorderRadius.circular(8.0),
              image: DecorationImage(image: NetworkImage(_product.thumbnail)),
            ),
          ),
        ),
      ],
    );
  }
}
