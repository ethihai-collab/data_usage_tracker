import 'package:flutter/material.dart';

class LogScreen extends StatefulWidget {
  @override
  _LogScreenState createState() => _LogScreenState();
}

class _LogScreenState extends State<LogScreen> {
  String activityType = 'Streaming';
  String timeSpent = '';
  String notes = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Log')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            DropdownButtonFormField<String>(
              value: activityType,
              items: ['Streaming', 'Browsing', 'Social Media', 'Cloud Upload']
                  .map((type) => DropdownMenuItem(value: type, child: Text(type)))
                  .toList(),
              onChanged: (value) => setState(() => activityType = value!),
              decoration: InputDecoration(labelText: 'Select Activity'),
            ),
            TextField(
              decoration: InputDecoration(labelText: 'Time Spent (e.g. 2 hours)'),
              onChanged: (value) => timeSpent = value,
            ),
            TextField(
              decoration: InputDecoration(labelText: 'Add Notes (optional)'),
              onChanged: (value) => notes = value,
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // Save log entry logic here
              },
              child: Text('Add to Log'),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 1,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.dashboard), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.edit), label: 'Log'),
          BottomNavigationBarItem(icon: Icon(Icons.bar_chart), label: 'Reports'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Settings'),
        ],
      ),
    );
  }
}
