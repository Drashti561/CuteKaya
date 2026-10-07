import 'package:flutter/material.dart';

class ProductList extends StatelessWidget {
  const ProductList({super.key});

  final List<String> products = const [
    'Product 1',
    'Product 2',
    'Product 3',
    'Product 4',
    'Product 5',
    'Product 6',
    'Product 7',
    'Product 8',
    'Product 9',
    'Product 10',
    'Product 11',
    'Product 12',
    'Product 13',
    'Product 14',
    'Product 15',
    'Product 16',
    'Product 17',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          return ListTile(
              leading: const Icon(Icons.shopping_cart),
              title: Text(products[index]),
              subtitle: Text('Product #${index + 1}'),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                print('Tapped on ${products[index]}');
              });
        },
      ),
    );
  }
}
