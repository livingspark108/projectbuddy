import 'package:flutter/material.dart';
import 'package:pjectbuddy/projecttaskdetail.dart';

class ProjectTaskScreen extends StatefulWidget {
  @override
  State<ProjectTaskScreen> createState() => _ProjectTaskScreenState();
}

class _ProjectTaskScreenState extends State<ProjectTaskScreen> {
  int selectedTab = 0;

  List<Map<String, dynamic>> tasks = [
    {
      'title': 'Payment Gateway Integration',
      'project': 'E-Commerce Platform',
      'priority': 'High Priority',
      'priorityColor': Colors.red,
      'progress': 0,
      'duration': '45 mins',
      'checked': false,
    },
    {
      'title': 'Home Page Design',
      'project': 'E-Commerce Platform',
      'priority': 'Moderate',
      'priorityColor': Colors.orange,
      'progress': 50,
      'duration': '45 mins',
      'checked': false,
    },
    {
      'title': 'Settings Features',
      'project': 'E-Commerce Platform',
      'progress': 100,
      'duration': '45 mins',
      'checked': true,
    },
  ];

  final List<String> tabs = ['All', 'Pending', 'WIP', 'Completed'];
  final List<int> counts = [3, 1, 1, 1];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("E-Commerce Platform"),
        leading: BackButton(),
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Tabs
            Row(
              children: List.generate(tabs.length, (index) {
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: GestureDetector(
                    onTap: () => setState(() => selectedTab = index),
                    child: _filterTab(tabs[index], counts[index], selectedTab == index),
                  ),
                );
              }),
            ),
            SizedBox(height: 16),

            // Search bar
            Row(
              children: [
                Expanded(
                  child: Container(
                    height: 48,
                    padding: EdgeInsets.symmetric(horizontal: 16),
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
                              hintText: "Search Task",
                              border: InputBorder.none,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(width: 12),
                Container(
                  height: 48,
                  width: 48,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(Icons.filter_alt_outlined),
                ),
              ],
            ),

            SizedBox(height: 20),

            // Task Cards
            Expanded(
              child: ListView.builder(
                itemCount: tasks.length,
                itemBuilder: (context, index) {
                  return _taskCard(tasks[index]);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _filterTab(String label, int count, bool selected) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: selected ? Colors.black : Colors.grey.shade200,
      ),
      child: Row(
        children: [
          Text(label, style: TextStyle(color: selected ? Colors.white : Colors.black87)),
          SizedBox(width: 4),
          CircleAvatar(
            radius: 10,
            backgroundColor: selected ? Colors.white : Colors.grey.shade400,
            child: Text(
              "$count",
              style: TextStyle(fontSize: 12, color: selected ? Colors.black : Colors.white),
            ),
          )
        ],
      ),
    );
  }

  Widget _taskCard(Map<String, dynamic> task) {
    return

      GestureDetector(
        onTap: () {
          Navigator.push(context,MaterialPageRoute(builder: (context) => PaymentGatewayScreen()));

        },child:

      Container(
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title row
          Row(
            children: [
              task['checked'] == true
                  ? Icon(Icons.check_box, color: Colors.deepPurple)
                  : Icon(Icons.check_box_outline_blank, color: Colors.black),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  task['title'],
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              )
            ],
          ),
          SizedBox(height: 4),
          Text(task['project'], style: TextStyle(color: Colors.grey)),

          if (task['priority'] != null) ...[
            SizedBox(height: 4),
            Text(
              "• ${task['priority']}",
              style: TextStyle(
                color: task['priorityColor'],
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],

          SizedBox(height: 8),

          Row(
            children: [
              Icon(Icons.radio_button_checked, size: 14, color: Colors.deepPurple),
              SizedBox(width: 4),
              Text("${task['progress']}%", style: TextStyle(fontSize: 13)),
              SizedBox(width: 16),
              Icon(Icons.access_time, size: 14, color: Colors.black),
              SizedBox(width: 4),
              Text(task['duration'] ?? '0 mins', style: TextStyle(fontSize: 13)),
            ],
          ),
        ],
      ),
    ));
  }
}
