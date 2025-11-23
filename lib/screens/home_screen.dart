import 'package:flutter/material.dart';
import '../data/category_data.dart';
import '../models/category.dart';
import 'product_list_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text(
          "MyShop Mini",
          style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title
            const Text(
              "Pilih Kategori",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 32),

            // Row with 3 Cards
            Row(
              children: categories.asMap().entries.map((entry) {
                final index = entry.key;
                final category = entry.value;

                // Define colors for each category by index
                final colorsList = [
                  [Colors.purple[100]!, Colors.deepPurple],
                  [Colors.blue[100]!, Colors.blue[700]!],
                  [Colors.orange[100]!, Colors.orange[700]!],
                ];
                final colorPair = colorsList[index % colorsList.length];

                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                ProductListScreen(category: category),
                          ),
                        );
                      },
                      child: Card(
                        elevation: 6,
                        shadowColor: colorPair[1].withOpacity(0.3),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 24),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              // Icon
                              Container(
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  color: colorPair[0],
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  category.icon,
                                  size: 40,
                                  color: colorPair[1],
                                ),
                              ),
                              const SizedBox(height: 16),

                              // Label
                              Text(
                                category.name,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black87,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}
