import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class Recipe {
  final String title;
  final String description;

  Recipe({required this.title, required this.description});
}

class MyApp extends StatelessWidget {
  final List<Recipe> recipes = [
    Recipe(title: 'Spaghetti Bolognese', description: 'Classic Italian pasta with meat sauce.'),
    Recipe(title: 'Chicken Curry', description: 'Spicy and creamy chicken curry.'),
    Recipe(title: 'Grilled Cheese Sandwich', description: 'Cheesy and crispy sandwich.'),
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Favorite Recipes',
      theme: ThemeData(primarySwatch: Colors.teal),
      home: HomeScreen(recipes: recipes),
    );
  }
}

class HomeScreen extends StatelessWidget {
  final List<Recipe> recipes;

  HomeScreen({required this.recipes});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Favorite Recipes')),
      body: ListView.builder(
        itemCount: recipes.length,
        itemBuilder: (context, index) {
          final recipe = recipes[index];
          return ListTile(
            title: Text(recipe.title),
            trailing: Icon(Icons.arrow_forward),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetailsScreen(recipe: recipe),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class DetailsScreen extends StatelessWidget {
  final Recipe recipe;

  DetailsScreen({required this.recipe});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(recipe.title)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Text(
          recipe.description,
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
