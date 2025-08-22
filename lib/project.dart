import 'package:flutter/material.dart';
import 'package:pjectbuddy/projectdetail.dart';

import 'home2.dart';

class MyProjectsScreen extends StatefulWidget {
  @override
  State<MyProjectsScreen> createState() => _MyProjectsScreenState();
}

class _MyProjectsScreenState extends State<MyProjectsScreen> {
  int selectedTab = 0;

  final List<Map<String, dynamic>> projects = [
    {
      'title': 'E-Commerce Platform',
      'hoursSpent': '75h',
      'totalHours': '120h',
      'daysLeft': '15',
      'manager': 'Michael Chen',
      'progress': 0.5,
    },
    {
      'title': 'Mobile Banking App',
      'hoursSpent': '180h',
      'totalHours': '200h',
      'daysLeft': '5',
      'manager': 'Michael Chen',
      'progress': 0.5,
    },
    {
      'title': 'CRM Dashboard',
      'hoursSpent': '25h',
      'totalHours': '80h',
      'daysLeft': '15',
      'manager': 'Michael Chen',
      'progress': 0.5,
    },
  ];

  final List<String> tabLabels = ['All', 'Pending', 'Closed'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("My Projects",style: TextStyle(color: Colors.black),),backgroundColor: Colors.white,),
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Tab Buttons
            Row(
              children: List.generate(tabLabels.length, (index) {
                return Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedTab = index;
                      });
                    },
                    child: _filterTab(tabLabels[index], index == 0 ? 3 : 0, selectedTab == index),
                  ),
                );
              }),
            ),
            SizedBox(height: 16),

            // Search Row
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
                              hintText: "Search Project Name / Manager",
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
                )
              ],
            ),

            SizedBox(height: 20),

            // Project List
            Expanded(
              child: ListView.builder(
                itemCount: projects.length,
                itemBuilder: (context, index) {
                  return _projectCard(projects[index]);
                },
              ),
            )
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
          Text(label,
              style: TextStyle(
                color: selected ? Colors.white : Colors.black87,
              )),
          SizedBox(width: 4),
          CircleAvatar(
            radius: 10,
            backgroundColor: selected ? Colors.white : Colors.grey.shade400,
            child: Text(
              "$count",
              style: TextStyle(
                fontSize: 12,
                color: selected ? Colors.black : Colors.white,
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _projectCard(Map<String, dynamic> p) {
    return

          GestureDetector(
          onTap: () {
      Navigator.push(context,MaterialPageRoute(builder: (context) => ProjectTaskScreen()));

    },


      child:
      Container(
      margin: EdgeInsets.only(bottom: 16),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(16),
        color: Colors.white,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title and progress
          Row(
            children: [
              Expanded(
                child: Text(
                  p['title'],
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
              ),
              Row(
                children: [
                  Icon(Icons.radio_button_checked,
                      size: 16, color: Colors.deepPurple),
                  SizedBox(width: 4),
                  Text('${(p['progress'] * 100).toInt()}%',
                      style: TextStyle(
                          color: Colors.deepPurple,
                          fontWeight: FontWeight.w500)),
                ],
              ),
            ],
          ),
          SizedBox(height: 8),
          // Time and deadline
          Row(
            children: [
              Icon(Icons.access_time, size: 16, color: Colors.grey),
              SizedBox(width: 4),
              Text('${p['hoursSpent']} / ${p['totalHours']}'),
              SizedBox(width: 16),
              Icon(Icons.calendar_month_outlined,
                  size: 16, color: Colors.orange),
              SizedBox(width: 4),
              Text('${p['daysLeft']} days left',
                  style: TextStyle(color: Colors.orange)),
            ],
          ),
          SizedBox(height: 8),
          // Manager & link
          Row(
            children: [
              Text("Manager: ", style: TextStyle(color: Colors.grey.shade600)),
              Text(p['manager'],
                  style: TextStyle(fontWeight: FontWeight.w500)),
              Spacer(),
              Text("View Details",
                  style: TextStyle(color: Colors.deepPurple)),
              Icon(Icons.arrow_right, color: Colors.deepPurple)
            ],
          )
        ],
      ),
    ));
  }
}
