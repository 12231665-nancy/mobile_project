import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../config.dart';
import '../cart_model.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<dynamic> _foods = [];
  List<dynamic> _categories = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchData();
  }

  Future<void> _fetchData() async {
    try {
      final foodsResponse = await http.get(Uri.parse(Config.getFoodsUrl));
      final catsResponse = await http.get(Uri.parse(Config.getCategoriesUrl));

      if (mounted) {
        setState(() {
          if (foodsResponse.statusCode == 200) {
            final data = json.decode(foodsResponse.body);
            // Handle if data is list or error object
            if (data is List) {
                _foods = data;
            } else {
                _foods = [];
            }
          }
           if (catsResponse.statusCode == 200) {
            final catData = json.decode(catsResponse.body);
             if (catData is List) {
                _categories = catData;
            } else {
                _categories = [];
            }
          }
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) setState(() => _isLoading = false);
      print('Error fetching data: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Delicious Food', style: GoogleFonts.poppins(fontWeight: FontWeight.bold)), 
        centerTitle: false,
        automaticallyImplyLeading: false, 
        actions: [
          IconButton(icon: const Icon(Icons.search), onPressed: () {}),
        ],
      ),
      body: _isLoading 
          ? const Center(child: CircularProgressIndicator())
          : Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Categories Section
              SizedBox(
                height: 60,
                child: ListView.separated(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  scrollDirection: Axis.horizontal,
                  itemCount: _categories.length,
                  separatorBuilder: (ctx, i) => const SizedBox(width: 12),
                  itemBuilder: (context, index) {
                    final cat = _categories[index];
                    return Chip(
                      label: Text(cat['name'] ?? 'Category', style: const TextStyle(fontWeight: FontWeight.bold)),
                      backgroundColor: Colors.deepOrange.withOpacity(0.1),
                      side: BorderSide.none,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
                    );
                  },
                ),
              ),
              const SizedBox(height: 8),

              // Foods Grid
              Expanded(
                child: GridView.builder(
                  padding: const EdgeInsets.all(16),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.8, 
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                  ),
                  itemCount: _foods.length,
                  itemBuilder: (context, index) {
                    final food = _foods[index];
                    return Card(
                      elevation: 2,
                      surfaceTintColor: Colors.white,
                      color: Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      child: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const CircleAvatar(
                              radius: 30,
                              backgroundColor: Colors.orangeAccent,
                              child: Icon(Icons.restaurant, size: 30, color: Colors.white),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              food['name'], 
                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16), 
                              maxLines: 1, 
                              overflow: TextOverflow.ellipsis,
                              textAlign: TextAlign.center,
                            ),
                            const Spacer(),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  '\$${food['price']}', 
                                  style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.deepOrange, fontSize: 16)
                                ),
                                InkWell(
                                  onTap: () {
                                    CartModel.add(food);
                                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                                      content: Text('${food['name']} added to cart'),
                                      duration: const Duration(milliseconds: 500),
                                    ));
                                  },
                                  child: const Icon(Icons.add_circle, color: Colors.deepOrange, size: 32),
                                )
                              ],
                            )
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
    );
  }
}
