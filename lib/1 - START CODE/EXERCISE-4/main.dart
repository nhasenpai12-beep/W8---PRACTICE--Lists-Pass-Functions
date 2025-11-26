import 'package:flutter/material.dart';

Color appColor = Colors.green[300] as Color;

// jokes.dart - Database of jokes
class Joke {
  final String title;
  final String description;

  Joke({required this.title, required this.description});
}

List<Joke> jokes = [
  Joke(title: "The Computer Joke", description: "Why do programmers prefer dark mode? Because light attracts bugs!"),
  Joke(title: "Array Joke", description: "Why do Java developers wear glasses? Because they don't C#!"),
  Joke(title: "The Loop", description: "A programmer's wife tells him: 'Run to the store and pick up a loaf of bread. If they have eggs, get a dozen.' The programmer comes home with 12 loaves of bread."),
  Joke(title: "SQL Joke", description: "A SQL query walks into a bar, walks up to two tables and asks, 'Can I join you?'"),
  Joke(title: "Stack Overflow", description: "How many programmers does it take to change a light bulb? None, it's a hardware problem!"),
  Joke(title: "Git Joke", description: "I would tell you a joke about UDP, but you might not get it."),
  Joke(title: "Python Joke", description: "Why do Python programmers have low self-esteem? They're constantly comparing self to others."),
  Joke(title: "Debug Joke", description: "Debugging is like being the detective in a crime movie where you're also the murderer."),
  Joke(title: "Binary Joke", description: "There are only 10 types of people in the world: those who understand binary and those who don't."),
  Joke(title: "Recursion", description: "To understand recursion, you must first understand recursion."),
  Joke(title: "Null Pointer", description: "Why was the JavaScript developer sad? Because he didn't Node how to Express himself."),
  Joke(title: "Boolean Joke", description: "Why do programmers always mix up Halloween and Christmas? Because Oct 31 == Dec 25!"),
  Joke(title: "CSS Joke", description: "How do you comfort a JavaScript bug? You console it."),
  Joke(title: "Algorithm", description: "An algorithm is just a fancy word for 'stuff we did a bunch of times and it worked'."),
  Joke(title: "Infinite Loop", description: "My code doesn't work, I have no idea why. My code works, I have no idea why."),
  Joke(title: "Semicolon", description: "In C we had to code our own bugs. In C++ we can inherit them."),
  Joke(title: "Memory Leak", description: "What's the object-oriented way to become wealthy? Inheritance."),
  Joke(title: "Cache", description: "There are two hard things in computer science: cache invalidation, naming things, and off-by-one errors."),
  Joke(title: "Async Joke", description: "I told my wife she was drawing her eyebrows too high. She looked surprised."),
  Joke(title: "Compiler", description: "A programmer had a problem. He thought he could solve it with threads. has Now problems. two he"),
  Joke(title: "Machine Learning", description: "Machine learning is like teenage sex: everyone talks about it, nobody really knows how to do it."),
  Joke(title: "Variables", description: "Why don't programmers like nature? It has too many bugs."),
];

void main() => runApp(MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: appColor,
          title: const Text("Favorite Jokes"),
        ),
        body: JokeList(),
      ),
    ));

class JokeList extends StatefulWidget {
  @override
  State<JokeList> createState() => _JokeListState();
}

class _JokeListState extends State<JokeList> {
  int? favoriteIndex;  // ✅ ONE variable tracks which joke is favorite
  
  void setFavorite(int index) {
    setState(() {
      if (favoriteIndex == index) {
        favoriteIndex = null;  // Unselect
      } else {
        favoriteIndex = index;  // ✅ Only THIS one becomes favorite
      }
    });
  }
  
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: jokes.length,
      itemBuilder: (context, index) {
        return FavoriteCard(
          joke: jokes[index],
          isFavorite: favoriteIndex == index,  // ✅ Parent tells if favorite
          onFavoriteClick: () => setFavorite(index),  // ✅ Parent controls it
        );
      },
    );
  }
}

class FavoriteCard extends StatelessWidget {  // ✅ Now STATELESS!
  final Joke joke;
  final bool isFavorite;  // ✅ Receives from parent
  final VoidCallback onFavoriteClick;  // ✅ Receives function from parent
  
  const FavoriteCard({
    required this.joke,
    required this.isFavorite,
    required this.onFavoriteClick,
  });
  
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(joke.title, style: TextStyle(fontWeight: FontWeight.bold)),
                Text(joke.description),
              ],
            ),
          ),
          IconButton(
            onPressed: onFavoriteClick,  // ✅ Calls parent's function
            icon: Icon(
              isFavorite ? Icons.favorite : Icons.favorite_border,
              color: isFavorite ? Colors.red : Colors.grey,
            ),
          )
        ],
      ),
    );
  }
}