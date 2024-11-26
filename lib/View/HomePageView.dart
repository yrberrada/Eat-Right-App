import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:hot_dogs/View/MealPlanPageView.dart';
import 'package:hot_dogs/View/RecipePageNavBarView.dart';
import 'package:hot_dogs/Model/ApiSearchModel.dart';
import 'package:hot_dogs/Model/ApiSearchTypesModel.dart';
import 'package:hot_dogs/View/RecipeListCardView.dart';
import 'package:hot_dogs/main.dart';
import 'package:cross_file/cross_file.dart';
import 'CameraView.dart';
import '../Model/FileStoreClient.dart';
import '../ViewModel/image_picker_viewmodel.dart';
import '../Model/FirebaseUserDatabase.dart';
import 'package:flutter/cupertino.dart';
import 'package:hot_dogs/View/MealPlanCalanderView.dart';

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
  TextEditingController journalController = TextEditingController();

  XFile? selectedFile;

  @override
  void initState() {
    super.initState();
    getName();
    fetchRecipes();
    quotes.shuffle();
    quote = quotes[0];
  }

  // Save the journal entry and file reference to Firestore
  void saveJournalEntry(String journalEntry) async {
    String? fileUrl;

    if (selectedFile != null) {
      // Upload the file and get the URL
      final fileBytes = await selectedFile!.readAsBytes();
      fileUrl = await fileStoreUploadBytes(fileBytes, 'journals', selectedFile!.name.split('.').last);
    }

    // Add the journal entry along with the file reference (if available)
    FirebaseFirestore.instance.collection('journals').add({
      'entry': journalEntry,
      'fileUrl': fileUrl, // Store the URL of the uploaded file (if any)
      'timestamp': FieldValue.serverTimestamp(), // Timestamp of the entry
    }).then((value) {
      journalController.clear(); // Clear the text field after saving
      setState(() {
        selectedFile = null; // Reset the file selection
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Journal entry saved!")),
      );
    }).catchError((error) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Failed to save entry: $error")),
      );
    });
  }

  // Retrieve journal entries from Firestore
  Stream<QuerySnapshot> getJournalEntries() {
    return FirebaseFirestore.instance
        .collection('journals')
        .orderBy('timestamp', descending: true) // Display newest entries first
        .snapshots();
  }

  // Pick a file from the user's device
  Future<void> pickFile() async {
    // Use a file picker or implementation to pick a file
    // Example using the `file_picker` package:
    // final result = await FilePicker.platform.pickFiles();
    // if (result != null && result.files.isNotEmpty) {
    //   setState(() {
    //     selectedFile = XFile(result.files.single.path!);
    //   });
    // }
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
          ),
                const SizedBox(height: 10),
            // Journal Entry TextField
              Container(
                padding: const EdgeInsets.all(24.0),
                decoration: BoxDecoration(
                  color: Colors.green[100],
                  border: Border.all(color: Colors.black, width: 4),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  children: [
                    TextField(
                      controller: journalController,
                      maxLines: 5,
                      decoration: InputDecoration(
                        labelText: "Write your journal entry",
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 10),
                    ElevatedButton(
                      onPressed: () {
                        String journalEntry = journalController.text;
                        if (journalEntry.isNotEmpty) {
                          saveJournalEntry(journalEntry);
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("Please write something")),
                          );
                        }
                      },
                      child: Text("Save Entry"),
                    ),
                    const SizedBox(height: 10),
                    ElevatedButton(
                      onPressed: pickFile,
                      child: Text("Pick a file to upload"),
                    ),
                    if (selectedFile != null) ...[
                      Text("Selected file: ${selectedFile!.name}"),
                    ],
                  ],
                ),
              ),

              const SizedBox(height: 10),

              // Display saved journal entries
              Container(
                padding: const EdgeInsets.all(24.0),
                decoration: BoxDecoration(
                  color: Colors.green[100],
                  border: Border.all(color: Colors.black, width: 4),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  children: [
                    Text(
                      "Your Journal Entries:",
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    StreamBuilder<QuerySnapshot>(
                      stream: getJournalEntries(),
                      builder: (context, snapshot) {
                        if (snapshot.connectionState == ConnectionState.waiting) {
                          return CircularProgressIndicator();
                        }

                        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                          return Text("No journal entries found.");
                        }

                        var entries = snapshot.data!.docs;
                        return ListView.builder(
                          shrinkWrap: true,
                          itemCount: entries.length,
                          itemBuilder: (context, index) {
                            var entry = entries[index];
                            return ListTile(
                              title: Text(entry['entry']),
                              subtitle: Text(
                                'Posted on: ${entry['timestamp'].toDate()}',
                                style: TextStyle(fontSize: 12),
                              ),
                              trailing: entry['fileUrl'] != null
                                  ? IconButton(
                                icon: Icon(Icons.attach_file),
                                onPressed: () {
                                  // Open the file URL (you can implement this further based on your file type)
                                  print("File URL: ${entry['fileUrl']}");
                                },
                              )
                                  : null,
                            );
                          },
                        );
                      },
                    ),
                  ],
                ),
              ),
            ],

                  ),
                )

            ),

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



