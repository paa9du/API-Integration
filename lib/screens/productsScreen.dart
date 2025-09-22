import 'dart:convert';

import 'package:flutter/material.dart';

import '../baseUrlClass.dart';
import '../endPointUrlClass.dart';
import '../productsModelClass.dart';
import 'package:http/http.dart' as http;

class productsScreen extends StatefulWidget {
  const productsScreen({super.key});

  @override
  State<productsScreen> createState() => _productsScreenState();
}

class _productsScreenState extends State<productsScreen> {
  Future<ProductModelClass> fetchProducts() async {
    final url = Uri.parse("${ApiConfig.baseUrl}${ApiEndpoints.products}");
    final response = await http.get(url);
    print("Product API URL : $url");
    print("Status Code: ${response.statusCode}");

    if (response.statusCode == 200) {
      print("Response Body: ${response.body}");

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Producrs Api Fetched Successfully"),
          duration: Duration(seconds: 5),
        ),
      );

      return ProductModelClass.fromJson(jsonDecode(response.body));
    } else {
      throw Exception("Failed to load Products API");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Product Screen'),
        centerTitle: true,
        backgroundColor: Colors.green,
      ),
      body: FutureBuilder<ProductModelClass>(
        future: fetchProducts(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          } else if (snapshot.hasData) {
            if (snapshot.data?.products == null ||
                snapshot.data!.products!.isEmpty) {
              return Center(child: Text('No Products Found'));
            }

            final productsinfo = snapshot.data!.products!;
            return ListView.builder(
              itemCount: productsinfo.length,
              itemBuilder: (context, index) {
                final productindex = productsinfo[index];
                return Card(
                  margin: EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Id: ${productindex.id}"),
                      Text("Title: ${productindex.title}"),
                      Text("Description: ${productindex.description}"),
                      Text("Price: ${productindex.price}"),
                      Text("Category: ${productindex.category}"),
                    ],
                  ),
                );
              },
            );
          } else {
            return Center(child: Text("Something went wrong"));
          }
        },
      ),
    );
  }
}
