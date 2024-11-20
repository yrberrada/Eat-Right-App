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
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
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
            )
          ],
        ),
      ),
    );
  }
}