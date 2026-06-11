import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:the_tarot_guru/home.dart';
import 'package:the_tarot_guru/main_screens/Products/productdetail.dart';
import 'package:the_tarot_guru/l10n/app_localizations.dart';
import 'dart:convert';

import 'cart.dart';

class Products extends StatefulWidget {
  const Products({super.key});

  @override
  _ProductsState createState() => _ProductsState();
}

class _ProductsState extends State<Products> {
  List<dynamic> productList = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchProducts();
  }

  Future<void> fetchProducts() async {
    String uri = "https://thetarotguru.com/tarotapi/productsapi.php";
    var requestBody = {
      'request_type': 'FetchProducts',
    };

    var res = await http.post(Uri.parse(uri), body: requestBody);

    if (res.statusCode == 200) {
      try {
        String responseBody = res.body;
        int jsonStartIndex = responseBody.indexOf('[');
        if (jsonStartIndex != -1) {
          responseBody = responseBody.substring(jsonStartIndex);
        }
        setState(() {
          productList = json.decode(responseBody);
          isLoading = false; // Set loading state to false when products are loaded
        });
      } catch (e) {
        setState(() {
          isLoading = false;
        });
        print('Error decoding products: $e');
      }
    } else {
      // Handle error response
      setState(() {
        isLoading = false; // Set loading state to false in case of error
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF15145D),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => AppSelect()),
            );
          },
        ),
        title: Text(
          AppLocalizations.of(context)!.bookslabel,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 20.0,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_bag, color: Colors.white),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => CartPage()),
              );
            },
          ),
        ],
      ),
      body: Stack(
        children: [
          Container(
            color: const Color(0xFF15145D),
          ),
          // Render spinner if loading, otherwise render product list
          isLoading ? _buildLoadingIndicator() : _buildProductList(),
        ],
      ),
    );
  }

  Widget _buildLoadingIndicator() {
    return const Center(
      child: CircularProgressIndicator(
        color: Colors.white,
      ),
    );
  }

  Widget _buildProductList() {
    return ListView.builder(
      itemCount: productList.length,
      itemBuilder: (context, index) {
        var product = productList[index];
        return _buildButton(context, product);
      },
    );
  }

  Widget _buildButton(BuildContext context, dynamic product) {
    String firstImageUrl = product['images'][0]['image_url'] ?? '';
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15.0),
          color: const Color(0xFF29297F),
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(5.0),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ProductInfoScreen(
                    productid: int.parse(product['id']),
                  ),
                ),
              );
            },
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(10),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.network(
                          firstImageUrl,
                          fit: BoxFit.cover,
                          width: 80,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.fromLTRB(0, 5, 5, 0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              product['title'] ?? '',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 22.0,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 5),
                            Text(
                              product['description'] ?? '',
                              maxLines: 3,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(color: Colors.white),
                            ),
                            const SizedBox(height: 15),
                            Text(
                              "${AppLocalizations.of(context)!.pricelabel} : ₹${product['price'] ?? ''}",
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                              ),
                            ),
                            const SizedBox(height: 15),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                Container(
                  alignment: Alignment.center,
                  decoration: const BoxDecoration(
                      color: Colors.white,
                    borderRadius: BorderRadius.only(bottomLeft: Radius.circular(10),bottomRight: Radius.circular(10))
                  ),
                  height: MediaQuery.sizeOf(context).height * 0.04,
                  width: double.maxFinite,

                  child: Text('Available Qty: ${product['qty']}',style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 18
                  ),),
                )
              ],
            )
          ),
        ),
      ),
    );
  }
}

