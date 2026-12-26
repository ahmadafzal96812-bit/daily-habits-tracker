import 'package:material_ui/material_ui.dart';

import 'package:http/http.dart' as http;

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'My App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              children: [
                Text(
                  "Daily Habbits",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                Text('Hello Ahmad 🙂', style: TextStyle(fontSize: 14)),
              ],
            ),
            CircleAvatar(child: Icon(Icons.person)),
          ],
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            SizedBox(
              width: double.infinity,
              height: 80,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(
                    children: [
                      Text(
                        'Mon',
                        style: TextStyle(fontSize: 14, color: Colors.grey),
                      ),
                      Text(
                        '14',
                        style: TextStyle(fontSize: 16, color: Colors.black),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      Text(
                        'Mon',
                        style: TextStyle(fontSize: 14, color: Colors.grey),
                      ),
                      Text(
                        '14',
                        style: TextStyle(fontSize: 16, color: Colors.black),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      Text(
                        'Tue',
                        style: TextStyle(fontSize: 14, color: Colors.grey),
                      ),
                      Text(
                        '15',
                        style: TextStyle(fontSize: 16, color: Colors.black),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      Container(
                        width: 40,
                        height: 50,
                        decoration: BoxDecoration(
                          color: Colors.blue,
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'wed',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              '16',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  Column(
                    children: [
                      Text(
                        'thu',
                        style: TextStyle(fontSize: 14, color: Colors.grey),
                      ),
                      Text(
                        '17',
                        style: TextStyle(fontSize: 16, color: Colors.black),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      Text(
                        'Fri ',
                        style: TextStyle(fontSize: 14, color: Colors.grey),
                      ),
                      Text(
                        '18',
                        style: TextStyle(fontSize: 16, color: Colors.black),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 2),
            HomeContainer(),
            SizedBox(height: 20),
            Categories(),
            SizedBox(height: 20),
            MultipleTaskCards(),
            FloatingActionButton(
              child: Icon(Icons.add),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: const Text("Add button pressed"),
                    behavior: SnackBarBehavior.floating,
                    duration: const Duration(seconds: 2),
                  ),
                );
              },
            ),
            BottomNavigationBar(),
          ],
        ),
      ),
    );
  }
}

class HomeContainer extends StatelessWidget {
  const HomeContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 210,
      width: double.infinity,
      padding: EdgeInsets.all(16),
      margin: EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: const Color.fromARGB(105, 11, 188, 211),
            blurRadius: 5,
          ),
        ],
        gradient: LinearGradient(
          colors: [
            Color.fromARGB(99, 218, 224, 224),
            Color.fromARGB(218, 105, 209, 235),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Todays Progress",
            style: TextStyle(fontSize: 21, fontWeight: FontWeight.w500),
          ),
          SizedBox(height: 30),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              CircularProgressIndicator(
                value: 0.7,
                strokeWidth: 8,
                backgroundColor: const Color.fromARGB(255, 190, 188, 188),
                valueColor: AlwaysStoppedAnimation<Color>(Colors.blue),
              ),
              SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "4 of 6 habits Done ",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 10),
                  Text(
                    "Keep going! You're doing great.",
                    style: TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                  SizedBox(height: 10),
                  Card(
                    elevation: 2,
                    color: Colors.blue.shade400,
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        "Streak: 7 days 🎃",
                        style: TextStyle(fontSize: 14, color: Colors.black),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class Categories extends StatelessWidget {
  const Categories({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Card(
          color: Colors.blue.shade400,
          child: Padding(
            padding: EdgeInsets.all(8.0),
            child: Text(
              "All",
              style: TextStyle(fontSize: 14, color: Colors.black),
            ),
          ),
        ),
        Card(
          child: Padding(
            padding: EdgeInsets.all(8.0),
            child: Text(
              "Health",
              style: TextStyle(fontSize: 14, color: Colors.black),
            ),
          ),
        ),
        Card(
          child: Padding(
            padding: EdgeInsets.all(8.0),
            child: Text(
              "Work",
              style: TextStyle(fontSize: 14, color: Colors.black),
            ),
          ),
        ),
        Card(
          child: Padding(
            padding: EdgeInsets.all(8.0),
            child: Text(
              "Mind",
              style: TextStyle(fontSize: 14, color: Colors.black),
            ),
          ),
        ),
        Card(
          child: Padding(
            padding: EdgeInsets.all(8.0),
            child: Text(
              "Fitness",
              style: TextStyle(fontSize: 14, color: Colors.black),
            ),
          ),
        ),
      ],
    );
  }
}

class MultipleTaskCards extends StatelessWidget {
  const MultipleTaskCards({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TaskCards(Icon(Icons.water_drop, color: Colors.white, size: 20)),
        SizedBox(height: 10),
        TaskCards(Icon(Icons.run_circle, color: Colors.white, size: 20)),
        SizedBox(height: 10),
        TaskCards(Icon(Icons.read_more, color: Colors.white, size: 20)),
      ],
    );
  }
}

class TaskCards extends StatelessWidget {
  TaskCards(this.icon, {super.key});
  Icon icon;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 80,
      width: double.infinity,
      child: Card(
        elevation: 2,
        child: Padding(
          padding: EdgeInsets.all(8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: Colors.blue.shade400,
                child: icon,
              ),
              SizedBox(width: 10),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Drink Water",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 4),
                  Text(
                    "Drink at least 8 glasses of water",
                    style: TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                ],
              ),
              SizedBox(width: 10),
              Card(
                color: Colors.grey.shade400,
                child: Padding(
                  padding: const EdgeInsets.all(2.0),
                  child: Icon(Icons.remove, color: Colors.white, size: 16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class BottomNavigationBar extends StatelessWidget {
  const BottomNavigationBar({super.key});

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      shape: CircularNotchedRectangle(),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          IconButton(
            icon: Icon(Icons.home, color: Colors.blue),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: const Text("Home button pressed"),
                  behavior: SnackBarBehavior.floating,
                  duration: const Duration(seconds: 2),
                ),
              );
            },
          ),
          IconButton(
            icon: Icon(Icons.search, color: Colors.blue),
            onPressed: () {},
          ),
          IconButton(
            icon: Icon(Icons.add, color: Colors.blue),
            onPressed: () {},
          ),
          IconButton(
            icon: Icon(Icons.notifications, color: Colors.blue),
            onPressed: () {},
          ),
          IconButton(
            icon: Icon(Icons.person, color: Colors.blue),
            onPressed: () {},
          ),
        ],
      ),
    );
  }
}

// class ApiPractice extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Center(
//       child: ElevatedButton(
//         onPressed: () {
//           ApiService().getUsers();
//         },
//         child: Text('Call API'),
//       ),
//     );
//   }
// }

// class ApiService {
//   String link = "https://jsonplaceholder.typicode.com/users";

//   void getUsers() async {
//     try {
//       final response = await http.get(Uri.parse(link));
//       print("Response status: ${response.statusCode}");
//       print("Response Body: ${response.body}");
//     } catch (e) {
//       print("Error: $e");
//     }
//   }
// }
