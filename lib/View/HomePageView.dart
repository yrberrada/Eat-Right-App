import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hot_dogs/Model/FirebaseUserDatabase.dart';
import 'package:hot_dogs/View/MealPlanPageView.dart';
import 'package:hot_dogs/View/MealPlanCalanderView.dart';
import 'package:hot_dogs/View/RecipePageNavBarView.dart';
import 'package:hot_dogs/Model/ApiSearchModel.dart';
import 'package:hot_dogs/Model/ApiSearchTypesModel.dart';
import 'package:hot_dogs/View/RecipeListCardView.dart';
import 'package:hot_dogs/main.dart';

import '../Model/RecipeModel.dart';


class AsyncTextWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Text>(
      future: getName(), // Call your async function here
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return CircularProgressIndicator(); // Show a loading indicator while waiting
        } else if (snapshot.hasError) {
          return Text('Error: ${snapshot.error}');
        } else {
          return snapshot.data ?? Text('No data'); // Display the result
        }
      },
    );
  }
}


Future<Text> getName() async {
  var user = await FirebaseUserDatabase().getCurrentUser();
  String name = await user.getName();

  return Text(
    'Hello $name!',
    style: TextStyle(color: Colors.green, fontSize: 20, fontWeight: FontWeight.bold),

  );
}

class HomePageView extends StatefulWidget {
  @override
  _HomePageViewState createState() => _HomePageViewState();
}

class _HomePageViewState extends State<HomePageView> {

  List<Recipe> _recipes = []; // Initialize an empty list for recipes
  List<String> quotes = ['Health is not about the weight you lose, but about the life you gain!', 'A healthy outside starts from the inside', 'Wellness is the key to a rich, fulfilling life', 'Remember to eat well!', 'The greatest wealth is health'];
  String quote = '';

  @override
  void initState() {
    super.initState();
    getName();
    fetchRecipes();
    quotes.shuffle();
    quote = quotes[0];
  }

  void fetchRecipes() async {

    var recipes = await ApiSearchModel().apiSearch(ApiSearchType.ByLetter, null, 'c', null);
    setState(() {
      _recipes = recipes;
    });
  }

  @override
  Widget build(BuildContext context) {
    if(_recipes.isNotEmpty) {
      return Scaffold(
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                SizedBox(height: 20,),
                Row(
                  children: [
                Padding(
                    padding: EdgeInsets.all(16.0),
                    child:
                    AsyncTextWidget()
                ),
                ]
                ),
                const SizedBox(height: 10),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.green[100],
                    border: Border.all(color: Colors.black, width: 4),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 30),
                            child: Text("Recipe of the Day:", style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.black
                            ),),
                          )
                        ],
                      ),
                      RecipeCard(recipe: _recipes[0]),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                Container(
                  padding: const EdgeInsets.all(16.0),
                  decoration: BoxDecoration(
                    color: Colors.green[100],
                    border: Border.all(color: Colors.black, width: 4),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Row(
                    children: [ Column(
                    children: [
                      Text(
                        "Calories left to eat today: \n500",
                        style: TextStyle(
                            fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  ],
                  ),
                ),
                SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.all(24.0),
                  decoration: BoxDecoration(
                    color: Colors.green[100],
                    border: Border.all(color: Colors.black, width: 4),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      InkWell(
                          child: Text('Meal PLan', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => TheMealPlanPage()),
                            );
                          }
                      ),
                      Spacer(),
                      Icon(Icons.calendar_month_outlined)
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.all(24.0),
                  constraints: const BoxConstraints(
                    minWidth: 1000, // Minimum height for the container
                  ),
                  decoration: BoxDecoration(
                    color: Colors.green[100],
                    border: Border.all(color: Colors.black, width: 4),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start, // Align content to the left
                    children: [
                      const Text(
                        "Quote of the day:",
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8), // Add spacing between title and quote
                      Text(
                        "$quote",
                        style: TextStyle(fontSize: 16),
                        softWrap: true, // Ensure text wraps properly
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        ), // Display the selected page
      );
    }
    else {
      return const Padding(
          padding: const EdgeInsets.all(50.00),
          child: Center (
            child: CircularProgressIndicator(),
          )
      );
    }
  }
}
