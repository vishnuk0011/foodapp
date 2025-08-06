import 'package:flutter/material.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  final List<Map<String, String>> foodItems = const [
    {
      'name': 'Cheese Burger',
      'price': '\$5.99',
      'image': 'assets/images/burger.png',
    },
    {
      'name': 'Pepperoni Pizza',
      'price': '\$8.49',
      'image': 'assets/images/pizza.png',
    },
    {
      'name': 'Fried Chicken',
      'price': '\$6.99',
      'image': 'assets/images/chicken.png',
    },
    {
      'name': 'Veggie Burger',
      'price': '\$5.49',
      'image': 'assets/images/burger2.png',
    },
    // Add more items if you want
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Menu'),
        backgroundColor: Colors.brown,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Categories
            const Text(
              'Categories',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            SizedBox(
              height: 40,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: const [
                  CategoryChip(label: 'Burger'),
                  CategoryChip(label: 'Pizza'),
                  CategoryChip(label: 'Chicken'),
                  CategoryChip(label: 'Drinks'),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Grid of food items
            Expanded(
              child: GridView.builder(
                itemCount: foodItems.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 0.75,
                ),
                itemBuilder: (context, index) {
                  final item = foodItems[index];
                  return FoodCard(
                    name: item['name']!,
                    price: item['price']!,
                    image: item['image']!,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CategoryChip extends StatelessWidget {
  final String label;

  const CategoryChip({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: Chip(
        label: Text(label),
        backgroundColor: Colors.brown.shade100,
        labelStyle: const TextStyle(color: Colors.brown),
      ),
    );
  }
}

class FoodCard extends StatelessWidget {
  final String name;
  final String price;
  final String image;

  const FoodCard({
    super.key,
    required this.name,
    required this.price,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape:
      RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Column(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: Image.asset(image, fit: BoxFit.contain),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            name,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          Text(
            price,
            style: const TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}
