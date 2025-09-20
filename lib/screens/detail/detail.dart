import 'package:app_demo/providers/products_provider.dart';
import 'package:app_demo/providers/user_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_rating/flutter_rating.dart';

class DetailScreen extends StatefulWidget {
  final String id;
  DetailScreen({super.key, required this.id});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ProductProvider>().getProductById(widget.id);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalle del producto'),
        centerTitle: true,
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
                    onPressed: () => productProvider.getProductById(widget.id),
                    child: const Text('Reintentar'),
                  ),
                ],
              ),
            );
          }

          if (productProvider.products.isEmpty) {
            return const Center(child: Text('No hay usuarios'));
          }

          if (productProvider.product != null) {
            final product = productProvider.product;
            return Scaffold(
      appBar: AppBar(
        title: const Text('Detalle del producto'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: _DetailView(
          id: product!.id,
          mini: product.thumbnail,
          title: product.title,
          price: product.price,
          category: product.category,
          url: product.thumbnail,
          description: product.description,
          brand: product.brand,
          sku: product.sku,
          rating: product.rating,
        ),
      ),
    );
          }

          return const Center(child: CircularProgressIndicator());
          /*return ListView.builder(
            //itemCount: productProvider.product?.id.toInt(),
            itemBuilder: (context, index) {
              final product = productProvider.product;
              return ListTile(
                leading: CircleAvatar(child: Text(product!.id.toString())),
                title: Text(product.title),
                subtitle: Text(product.thumbnail),
                trailing: IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: () {},
                ),
              );
            },
          );*/
        },
      ),
    );
  }
}
/*
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalle del producto'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: _DetailView(
          id: detail['id'],
          mini: detail['mini'],
          title: detail['title'],
          price: detail['price'],
          category: detail['category'],
          url: detail['url'],
          description: detail['description'],
          brand: detail['brand'],
          sku: detail['sku'],
          rating: detail['rating'],
        ),
      ),
    );
  }
}*/

class _DetailView extends StatelessWidget {
  final int id;
  final String title;
  final String description;
  final String category;
  final String brand;
  final String sku;
  final String url;
  final String mini;
  final double price;
  final double rating;

  const _DetailView({
    required this.id,
    required this.title,
    required this.price,
    required this.category,
    required this.url,
    required this.description,
    required this.brand,
    required this.sku,
    required this.rating,
    required this.mini,
  });

  @override
  Widget build(BuildContext context) {
    final categoria = category.toUpperCase();
    return Column(
      children: [
        Align(
          alignment: AlignmentGeometry.topLeft,
          child: Column(
            children: [
              Text(
                title,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 20),
        Align(
          child: Text(
            description,
            style: TextStyle(color: Colors.black54, fontSize: 12),
          ),
        ),
        SizedBox(height: 20),
        Row(
          children: [
            Image.network(mini, width: 150),
            Column(
              children: [
                Text(
                  categoria,
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 10),
                Text('Precio: usd $price'),
                SizedBox(height: 10),
                Text('SKU: $sku'),
                SizedBox(height: 10),
                Text('Marca: $brand'),
                SizedBox(height: 10),
                StarRating(size: 20, rating: rating),
              ],
            ),
          ],
        ),
        SizedBox(height: 20),
        ElevatedButton(
          onPressed: () {},
          child: Row(
            children: [
              Text('Agregar'),
              SizedBox(width: 5),
              Icon(Icons.shopping_cart_rounded),
            ],
          ),
        ),
      ],
    );
  }
}
