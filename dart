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
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart'; // Add this package for charts

class ReportsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Reports')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text('Weekly Data Usage Trend', style: TextStyle(fontSize: 18)),
            SizedBox(height: 200, child: LineChart(LineChartData(/* chart config */))),
            SizedBox(height: 20),
            Text('Weekly Breakdown', style: TextStyle(fontSize: 18)),
            SizedBox(height: 200, child: PieChart(PieChartData(/* chart config */))),
            SizedBox(height: 20),
            Container(
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text('Insight: Your highest usage day this week was Thursday'),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 2,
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
