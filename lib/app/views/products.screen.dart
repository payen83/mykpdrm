import 'package:flutter/material.dart';
import 'dart:developer';

import 'package:mykpdrm/app/services/api.service.dart';

class ProductsScreen extends StatefulWidget {
  const ProductsScreen({super.key});

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  List productList = [];

  @override
  void initState() {
    super.initState();
    getProducts();
  }

  void getProducts() async {
    try {
      var result = await api.getHttp('/products');
      if (result != null) {
        setState(() {
          productList = result;
        });
        log(productList.toString());
      }
    } catch (e) {
      log('Error in getting products: ${e.toString()}');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text('Products'),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            for (var product in productList)
              Card(
                margin: EdgeInsets.fromLTRB(16, 8, 16, 0),
                child: Column(
                  children: [
                    Container(
                      margin: EdgeInsets.all(16),
                      width: MediaQuery.of(context).size.width,
                      height: 200,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey, width: 1),
                      ),
                      child: product['image'] != null
                          ? Image.network(
                              product['image'],
                              fit: BoxFit.contain,
                              errorBuilder: (context, error, stack) =>
                                  const Icon(Icons.broken_image, size: 48),
                            )
                          : Image.asset('assets/images/lake.jpg',
                              fit: BoxFit.cover),
                    ),
                    Container(
                      alignment: Alignment.center,
                      margin: EdgeInsets.all(16),
                      width: MediaQuery.of(context).size.width,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Padding(
                            padding: EdgeInsets.only(bottom: 4),
                            child: Text(
                              product['title'],
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          Text('\$${product['price']}', style: TextStyle(fontSize: 16)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
