import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const PetsScreen(),
      routes: {
        '/add_pet': (context) => const AddPetScreen(),
        '/pet_profile': (context) => const PetProfileScreen(),
      },
    );
  }
}

class PetsScreen extends StatelessWidget {
  const PetsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> pets = [
      {'name': 'Ella', 'image': 'assets/dog_icon.png'},
      {'name': 'Catty', 'image': 'assets/cat_icon.png'},
      {'name': 'pills and ell', 'image': 'assets/bird_icon.png'},
      {'name': 'Tiger komando', 'image': 'assets/fish_icon.png'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Your Pets'),
        backgroundColor: Colors.amber[400],
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context); // Back to previous screen
          },
        ),
        actions: [
          TextButton(
            onPressed: () {
              // Navigate to the pet profile screen
              Navigator.pushNamed(context, '/pet_profile');
            },
            child: const Text(
              'View pet\'s profile',
              style: TextStyle(color: Colors.black),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView.builder(
          itemCount: pets.length,
          itemBuilder: (context, index) {
            return ListTile(
              contentPadding: const EdgeInsets.symmetric(vertical: 10),
              leading: CircleAvatar(
                backgroundImage: AssetImage(pets[index]['image']!),
                radius: 30,
              ),
              title: Text(pets[index]['name']!),
              trailing: IconButton(
                icon: const Icon(Icons.arrow_forward),
                onPressed: () {
                  // Navigate to pet profile screen
                  Navigator.pushNamed(context, '/pet_profile');
                },
              ),
            );
          },
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color(0xFFFFCC66),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: ""),
        ],
        currentIndex: 0,
        onTap: (index) {},
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.black54,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, '/add_pet');
        },
        backgroundColor: const Color(0xFFFFCC66),
        child: const Icon(Icons.add),
      ),
    );
  }
}

class AddPetScreen extends StatelessWidget {
  const AddPetScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Pet'),
        backgroundColor: Colors.amber[400],
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context); // Back to previous screen
          },
        ),
      ),
      body: const Center(child: Text('Add your pet details here!')),
    );
  }
}

class PetProfileScreen extends StatelessWidget {
  const PetProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pet Profile'),
        backgroundColor: Colors.amber[400],
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context); // Back to previous screen
          },
        ),
      ),
      body: const Center(child: Text('View the details of your pet here!')),
    );
  }
}
