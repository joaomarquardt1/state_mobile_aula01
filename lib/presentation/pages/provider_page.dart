import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../state/provider/counter_provider.dart';

class ProviderPage extends StatelessWidget {
  const ProviderPage({super.key});

  @override
  Widget build(BuildContext context) {

    final provider = context.watch<CounterProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Produtos"),
      ),
      body: ListView.builder(
        itemCount: provider.products.length,
        itemBuilder: (context, index) {

          final product = provider.products[index];

          return ListTile(
            title: Text(product.name),
            subtitle: Text("R\$ ${product.price}"),
            trailing: IconButton(
              icon: Icon(
                product.favorite
                    ? Icons.star
                    : Icons.star_border,
                color: Colors.amber,
              ),
              onPressed: () {
                provider.toggleFavorite(product);
              },
            ),
          );
        },
      ),
    );
  }
}