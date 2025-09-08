import 'package:flutter/material.dart';

class ViewDiaryScreen extends StatelessWidget {
  const ViewDiaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Sample data for diary entries
    final List<Map<String, String>> diaryEntries = [
      {'date': 'Apr 24, 2024', 'entry': 'Had a great day today!'},
      {'date': 'Apr 23, 2024', 'entry': 'It was a busy day at work.'},
      {'date': 'Apr 22, 2024', 'entry': 'Went for a walk in the park.'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('View Diary Entries'),
        backgroundColor: Colors.amber[400],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: ListView.builder(
          itemCount: diaryEntries.length,
          itemBuilder: (context, index) {
            return Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              margin: const EdgeInsets.only(bottom: 16),
              elevation: 4,
              child: ListTile(
                contentPadding: const EdgeInsets.all(16),
                title: Text(
                  diaryEntries[index]['date']!,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                subtitle: Text(diaryEntries[index]['entry']!),
                trailing: IconButton(
                  icon: const Icon(Icons.arrow_forward),
                  onPressed: () {
                    // Navigate to the detailed entry screen
                    // You could navigate to another screen with more info
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => DetailedDiaryEntryScreen(
                          entry: diaryEntries[index],
                        ),
                      ),
                    );
                  },
                ),
              ),
            );
          },
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color(0xFFFFCC66),
        currentIndex: 0,
        onTap: (index) {},
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.black54,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: ""),
        ],
      ),
    );
  }
}

class DetailedDiaryEntryScreen extends StatelessWidget {
  final Map<String, String> entry;

  const DetailedDiaryEntryScreen({Key? key, required this.entry})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Diary Entry Details'),
        backgroundColor: Colors.amber[400],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              entry['date']!,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Text(entry['entry']!, style: const TextStyle(fontSize: 18)),
          ],
        ),
      ),
    );
  }
}
