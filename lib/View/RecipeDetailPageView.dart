import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hot_dogs/Model/RecipeModel.dart';

class RecipeDetailPageView extends StatefulWidget {

  final Recipe recipe;

  const RecipeDetailPageView({super.key, required this.recipe});

  @override
  State<StatefulWidget> createState() => _RecipeDetailPageState();

}

class _RecipeDetailPageState extends State<RecipeDetailPageView> {

  int servingsCount = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Positioned(child: Container(
                  height: MediaQuery.of(context).size.width - 20,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                        image: NetworkImage(widget.recipe.mealPicture),
                        fit: BoxFit.fill,
                      ),
                    )
                  )
                ),
                Positioned(
                  top: 40,
                  left: 10,
                  right: 10,
                  child: Row(
                    children: [
                      IconButton(
                        onPressed: (){Navigator.pop(context);},
                        style: IconButton.styleFrom(
                          backgroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          fixedSize: const Size(50, 50),
                        ),
                        icon: const Icon(CupertinoIcons.chevron_back),
                      ),
                      const Spacer(),
                      IconButton(
                        onPressed: (){/*TODO Do Favorite Code*/},
                        style: IconButton.styleFrom(
                          backgroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          fixedSize: const Size(50, 50),
                        ),
                        icon: const Icon(CupertinoIcons.star),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  left:0,
                    right:0,
                    top: MediaQuery.of(context).size.width - 50,
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.only(topRight: Radius.circular(20), topLeft: Radius.circular(20))
                      ),
                    )
                ),
              ],
            ),
            SizedBox(height: 10),
            Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.recipe.name,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold
                      ),
                    )
                  ],
                ),
            ),
            SizedBox(height: 5),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.recipe.category,
                    style: const TextStyle(
                      fontSize: 15,
                      color: Colors.grey
                    ),
                  )
                ],
              ),
            ),
            SizedBox(height: 20),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child:
            Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Ingredients",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 10,),
                    Text(
                      "How many servings?",
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey
                      ),
                    )
                  ],
                ),
                Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  decoration: BoxDecoration(
                    border: Border.all(
                      width: 2.5,
                      color: Colors.grey.shade300,
                    ),
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(onPressed: (){setState(() {
                        if(servingsCount > 1) {
                          servingsCount--;
                        }
                      });}, icon: const Icon(CupertinoIcons.minus)),
                      Text(
                        servingsCount.toString(),
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      IconButton(onPressed: (){setState(() {
                        servingsCount++;
                      });}, icon: const Icon(CupertinoIcons.add)),
                    ],
                  ),
                )
              ],
            )
            ),
            Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
              child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: widget.recipe.ingredients.length,
                  itemBuilder: (context, index) {
                    final ingredient = widget.recipe.ingredients[index];
                    final measuremnt = widget.recipe.measurements[index];
                    return Row(
                      children: [
                        Text(measuremnt),
                        Spacer(),
                        Text(ingredient)
                      ],
                    );
                  }
              ),
            ),
            SizedBox(height: 20,),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text(widget.recipe.instructions)
            ),
          ],
        ),
      ),
    );
  }
}