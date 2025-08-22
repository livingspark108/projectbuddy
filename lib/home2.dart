import 'dart:async';
import 'package:flutter/material.dart';
import 'package:pjectbuddy/project.dart';
import 'package:pjectbuddy/settings.dart';
import 'package:pjectbuddy/tickets.dart';

import 'createtask.dart';
import 'leave.dart';



class DashboardScreen1 extends StatefulWidget {
  @override
  _DashboardScreenState createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen1> {
  Duration _elapsed = Duration.zero;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startStopwatch();
  }

  void _startStopwatch() {
    _timer = Timer.periodic(Duration(seconds: 1), (_) {
      setState(() {
        _elapsed += Duration(seconds: 1);
      });
    });
  }

  String _twoDigits(int n) => n.toString().padLeft(2, '0');

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Widget _timeDisplay() {
    final h = _twoDigits(_elapsed.inHours);
    final m = _twoDigits(_elapsed.inMinutes.remainder(60));
    final s = _twoDigits(_elapsed.inSeconds.remainder(60));

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _timeUnit(h, "Hrs"),
        Text(" : ", style: TextStyle(fontSize: 28, color: Colors.purple)),
        _timeUnit(m, "Mins"),
        Text(" : ", style: TextStyle(fontSize: 28, color: Colors.pink)),
        _timeUnit(s, "Secs"),
      ],
    );
  }

  Widget _timeUnit(String value, String label) {
    return Column(
      children: [
        Text(value, style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Colors.pink)),
        Text(label),
      ],
    );
  }

  Widget _taskTile(String title, String user, {String? priority, bool checked = false, Color? color}) {
    return ListTile(
      leading: Checkbox(
        value: checked,
        onChanged: (_) {},
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
        activeColor: Colors.deepPurple,
      ),
      title: Text(title, style: TextStyle(fontWeight: FontWeight.w500)),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(user),
          if (priority != null)
            Text("• $priority", style: TextStyle(color: color, fontSize: 12)),
        ],
      ),
    );
  }


  Widget _centerAddButton() {
    return
      GestureDetector( onTap: () async {


        showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          builder: (context) => TaskCreateBottomSheet(),
        );
      },child:

      Container(
      height: 48,
      width: 48,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          colors: [Colors.purple.shade200, Colors.pink.shade200],
        ),
      ),
      child: Center(
        child: Container(
          height: 44,
          width: 44,
          decoration: BoxDecoration(
            shape: BoxShape.rectangle,
            color: Colors.white,
            border: Border.all(
              color: Colors.purple.shade100,
              width: 3,
            ),
          ),
          child: Icon(Icons.add, color: Colors.purple, size: 24),
        ),
      ),
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        notchMargin: 8,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _navItem(Icons.home, "Home", onTap: () {
                // Already on Home
              }),
              _navItem(Icons.access_time_rounded, "Leave", onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => LeaveScreen()), // Replace with your Leave screen
                );
              }),
              _centerAddButton(),
              _navItem(Icons.folder_open, "Projects", onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => MyProjectsScreen()), // Replace with your Projects screen
                );
              }),
              _navItem(Icons.gavel_rounded, "Tickets", onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => TicketScreen()), // Replace with your Tickets screen
                );
              }),
            ],
          ),
        ),
      ),


      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Text('Today', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                      Icon(Icons.keyboard_arrow_down),
                    ],
                  ),

                  GestureDetector( onTap: () async {


                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      backgroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                      ),
                      builder: (context) => SettingsBottomSheet(),
                    );
                  },child:


                  Icon(Icons.settings)),
                ],
              ),

              SizedBox(height: 20),

              // Search
              Container(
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
              ),

              SizedBox(height: 20),

              // Tabs
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _tabItem(Icons.work, 'At Office', true),
                  SizedBox(width: 24),
                  _tabItem(Icons.home, 'WFH', false),
                ],
              ),

              SizedBox(height: 20),

              // Clock Card
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  color: Colors.grey.shade100,
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Text('June 25, Wednesday'),
                        Spacer(),
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.green.shade100,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text("Working", style: TextStyle(color: Colors.green)),
                        ),
                      ],
                    ),
                    SizedBox(height: 10),
                    _timeDisplay(),
                    SizedBox(height: 16),
                    Container(
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        color: Colors.white,
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.person_outline),
                          SizedBox(width: 12),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Braj Kishori", style: TextStyle(fontWeight: FontWeight.bold)),
                              Text("Redesign Home Page", style: TextStyle(fontSize: 12)),
                            ],
                          ),
                          Spacer(),
                          Icon(Icons.arrow_forward_ios, size: 16),
                        ],
                      ),
                    ),
                    SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: () {},
                            icon: Icon(Icons.local_cafe_outlined, color: Colors.orange),
                            label: Text(
                              "Go for Break",
                              style: TextStyle(color: Colors.orange,fontSize: 12),
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.orange.shade50, // Light orange background
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 12),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () {},
                            child: Text("Clock Out"),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.red,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _timeStatus("10:03", "Clock In"),
                        _timeStatus("--", "Clock Out"),
                        _timeStatus("00:00:00", "Break", highlight: true),
                      ],
                    ),
                  ],
                ),
              ),

              SizedBox(height: 24),

              // Tasks
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Recent Tasks", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  TextButton(onPressed: () {}, child: Text("View all")),
                ],
              ),
              _taskTile("Home Page", "Braj Kishori", priority: "Moderate", color: Colors.orange),
              _taskTile("Product Details Page", "Braj Kishori", priority: "High Priority", color: Colors.red),
              _taskTile("Categories Page", "Braj Kishori", priority: "High Priority", color: Colors.red),
              _taskTile("Checkout Page", "Braj Kishori", checked: true),
              _taskTile("Sign up Page", "Braj Kishori", checked: true),
              _taskTile("Login Page", "Braj Kishori", checked: true),
            ],
          ),
        ),
      ),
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

  Widget _timeStatus(String value, String label, {bool highlight = false}) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 16,
            color: highlight ? Colors.orange : Colors.black,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 4),
        Text(label),
      ],
    );
  }
  Widget _navItem(IconData icon, String label, {VoidCallback? onTap}) {
    return InkWell(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.black87),
          SizedBox(height: 4),
          Text(label, style: TextStyle(fontSize: 12)),
        ],
      ),
    );
  }

}
