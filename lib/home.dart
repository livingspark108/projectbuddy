import 'dart:async';

import 'package:flutter/material.dart';



class DashboardScreen extends StatelessWidget {
  final List<Map<String, dynamic>> tasks = [
    {
      'title': 'Home Page',
      'user': 'Braj Kishori',
      'priority': 'Moderate',
      'color': Colors.orange,
      'completed': false,
    },
    {
      'title': 'Product Details Page',
      'user': 'Braj Kishori',
      'priority': 'High Priority',
      'color': Colors.red,
      'completed': false,
    },
    {
      'title': 'Categories Page',
      'user': 'Braj Kishori',
      'priority': 'High Priority',
      'color': Colors.red,
      'completed': false,
    },
    {
      'title': 'Checkout Page',
      'user': 'Braj Kishori',
      'completed': true,
    },
    {
      'title': 'Sign up Page',
      'user': 'Braj Kishori',
      'completed': true,
    },
    {
      'title': 'Login Page',
      'user': 'Braj Kishori',
      'completed': true,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _topBar(),
              SizedBox(height: 20),
              _searchBox(),
              SizedBox(height: 20),
              _modeTabs(),
              SizedBox(height: 20),
              _clockCard(),
              SizedBox(height: 24),
              _recentTasksHeader(),
              SizedBox(height: 12),
              ...tasks.map((task) => _taskTile(task)).toList(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _topBar() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Text(
              'Today',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            Icon(Icons.keyboard_arrow_down_rounded),
          ],
        ),
        Icon(Icons.settings),
      ],
    );
  }

  Widget _searchBox() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16),
      height: 48,
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(Icons.search, color: Colors.grey),
          SizedBox(width: 10),
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: "Search Project Name / Manager",
                border: InputBorder.none,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _modeTabs() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _tabItem(Icons.work, 'At Office', true),
        SizedBox(width: 24),
        _tabItem(Icons.home, 'WFH', false),
      ],
    );
  }

  Widget _tabItem(IconData icon, String label, bool selected) {
    return Column(
      children: [
        Icon(icon, color: selected ? Colors.deepPurple : Colors.grey),
        SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontWeight: FontWeight.w500,
            color: selected ? Colors.deepPurple : Colors.grey,
          ),
        ),
        if (selected)
          Container(
            margin: EdgeInsets.only(top: 4),
            height: 2,
            width: 50,
            color: Colors.deepPurple,
          ),
      ],
    );
  }

  Widget _clockCard() {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: LinearGradient(
          colors: [Colors.white, Colors.deepPurple.shade50],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(0, 4))
        ],
      ),
      child: Column(
        children: [
          Text(
            'June 25, Wednesday',
            style: TextStyle(fontSize: 16, color: Colors.black54),
          ),
          SizedBox(height: 12),
          StopwatchTimer(),
          SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.black,
              padding: EdgeInsets.symmetric(horizontal: 60, vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: Text("Clock In"),
          ),
          SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _timeStatus('--', 'Clock In'),
              _timeStatus('--', 'Clock Out'),
              _timeStatus('--', 'Break', highlight: true),
            ],
          )
        ],
      ),
    );
  }

  Widget _timeUnit(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
        ),
        Text(label),
      ],
    );
  }

  Widget _timeStatus(String time, String label, {bool highlight = false}) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: highlight ? Colors.orange.shade50 : Colors.grey.shade100,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Text(
            time,
            style: TextStyle(
              fontSize: 18,
              color: highlight ? Colors.orange : Colors.black87,
            ),
          ),
          Text(label),
        ],
      ),
    );
  }

  Widget _recentTasksHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Recent Tasks',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        TextButton(
          onPressed: () {},
          child: Text('View all'),
        )
      ],
    );
  }

  Widget _taskTile(Map<String, dynamic> task) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Checkbox(
            value: task['completed'],
            onChanged: (val) {},
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
            activeColor: Colors.deepPurple,
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  task['title'],
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 16,
                    decoration:
                    task['completed'] ? TextDecoration.lineThrough : null,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  task['user'],
                  style: TextStyle(fontSize: 13, color: Colors.black54),
                ),
                if (task.containsKey('priority')) ...[
                  SizedBox(height: 2),
                  Text(
                    '• ${task['priority']}',
                    style: TextStyle(
                      fontSize: 12,
                      color: task['color'],
                    ),
                  ),
                ]
              ],
            ),
          ),
        ],
      ),
    );
  }
}


class StopwatchTimer extends StatefulWidget {
  @override
  _StopwatchTimerState createState() => _StopwatchTimerState();
}

class _StopwatchTimerState extends State<StopwatchTimer> {
  Duration _elapsed = Duration.zero;
  Timer? _timer;

  void _startTimer() {
    _timer = Timer.periodic(Duration(seconds: 1), (_) {
      setState(() {
        _elapsed += Duration(seconds: 1);
      });
    });
  }

  void _stopTimer() {
    _timer?.cancel();
  }

  @override
  void initState() {
    super.initState();
    _startTimer(); // Start automatically; you can trigger manually instead
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String twoDigits(int n) => n.toString().padLeft(2, '0');

  @override
  Widget build(BuildContext context) {
    final hours = twoDigits(_elapsed.inHours);
    final minutes = twoDigits(_elapsed.inMinutes.remainder(60));
    final seconds = twoDigits(_elapsed.inSeconds.remainder(60));

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _timeUnit(hours, "Hrs"),
        _timeUnit(minutes, "Mins"),
        _timeUnit(seconds, "Secs"),
      ],
    );
  }

  Widget _timeUnit(String value, String label) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0),
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
          ),
          Text(label),
        ],
      ),
    );
  }
}
