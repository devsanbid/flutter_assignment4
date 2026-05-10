import 'package:flutter/material.dart';

class GridViewScreen extends StatelessWidget {
  const GridViewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> items = [
      {'name': 'Item 1', 'image': 'https://picsum.photos/200/200?random=1'},
      {'name': 'Item 2', 'image': 'https://picsum.photos/200/200?random=2'},
      {'name': 'Item 3', 'image': 'https://picsum.photos/200/200?random=3'},
      {'name': 'Item 4', 'image': 'https://picsum.photos/200/200?random=4'},
      {'name': 'Item 5', 'image': 'https://picsum.photos/200/200?random=5'},
      {'name': 'Item 6', 'image': 'https://picsum.photos/200/200?random=6'},
      {'name': 'Item 7', 'image': 'https://picsum.photos/200/200?random=7'},
      {'name': 'Item 8', 'image': 'https://picsum.photos/200/200?random=8'},
      {'name': 'Item 9', 'image': 'https://picsum.photos/200/200?random=9'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Grid View'),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(8),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
        ),
        itemCount: items.length,
        itemBuilder: (context, index) {
          return Card(
            child: Column(
              children: [
                Expanded(
                  child: Image.network(
                    items[index]['image'],
                    fit: BoxFit.cover,
                    width: double.infinity,
                    errorBuilder: (context, error, stackTrace) {
                      return const Center(
                        child: Icon(Icons.image_not_supported, size: 50),
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    items[index]['name'],
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}