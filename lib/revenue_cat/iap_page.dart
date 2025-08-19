import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:merolagani_poc/revenue_cat/product_page.dart';
import 'package:merolagani_poc/revenue_cat/revenue_cat_services.dart';

class IapPage extends StatefulWidget {
  const IapPage({super.key});

  @override
  State<IapPage> createState() => _IapPageState();
}

class _IapPageState extends State<IapPage> {
  @override
  void initState() {
    PurchaseApi().initPlatformState();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("IAP"),
      ),
      body: Center(
        child: Column(
          children: [
            const Text("Products"),
            ElevatedButton(
              onPressed: () async {
                final offerings = await PurchaseApi.fetchOffers();
                if (offerings.isEmpty) {
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                        content: Text("No Offerings available")));
                  }
                } else {
                  if (context.mounted) {
                    Navigator.push(
                        context,
                        CupertinoPageRoute(
                            builder: (ctx) =>
                                ProductPage(products: offerings)));
                  }
                }
              },
              child: const Text("View Products"),
            )
          ],
        ),
      ),
    );
  }
}
