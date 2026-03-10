import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/product.dart';

class DetailPage extends StatefulWidget {

  final Product product;

  const DetailPage({super.key, required this.product});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {

  void toggleFavorite() {
    setState(() {
      widget.product.isFavorite = !widget.product.isFavorite;
    });
  }

  @override
  Widget build(BuildContext context) {

    final product = widget.product;

    return Scaffold(

      appBar: AppBar(
        title: Text(product.name),
        actions: [

          IconButton(
            icon: Icon(
              Icons.favorite,
              color: product.isFavorite ? Colors.red : Colors.grey,
            ),
            onPressed: toggleFavorite,
          )

        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Image.network(product.image),

            const SizedBox(height: 20),

            Text(
              product.name,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Text("Category : ${product.category}"),
            Text("Rating : ${product.rating}"),
            Text("Price : Rp ${product.price}"),

            const SizedBox(height: 20),

            Text(product.description),

          ],
        ),
      ),
    );
  }
}