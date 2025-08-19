import 'package:flutter/material.dart';
import 'package:merolagani_poc/revenue_cat/revenue_cat_services.dart';
import 'package:purchases_flutter/purchases_flutter.dart';

class ProductPage extends StatefulWidget {
  const ProductPage({super.key, required this.products});

  final List<StoreProduct> products;

  @override
  State<ProductPage> createState() => _ProductPageState();
}

class _ProductPageState extends State<ProductPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Products Page"),
      ),
      body: Column(
        children: [
          ...widget.products.map(
            (e) => InkWell(
              onTap: () async => await PurchaseApi().purchaseProduct(e),
              child: ListTile(
                title: Text(e.title),
                subtitle: Text(e.identifier),
                trailing: Text(
                  e.priceString,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
