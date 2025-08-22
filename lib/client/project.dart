import 'package:flutter/material.dart';
import 'package:pjectbuddy/client/projecttask.dart';

import '../projecttaskdetail.dart';

void main() {
  runApp(const MaterialApp(
    home: ProjectDetailsScreen(),
    debugShowCheckedModeBanner: false,
  ));
}

class ProjectDetailsScreen extends StatefulWidget {
  const ProjectDetailsScreen({super.key});

  @override
  State<ProjectDetailsScreen> createState() => _ProjectDetailsScreenState();
}

class _ProjectDetailsScreenState extends State<ProjectDetailsScreen> {
  int selectedTabIndex = 0;

  final List<String> tabs = ['Info', 'Tasks', 'Agreements'];
  final List<int> badgeCounts = [0, 12, 3];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        iconTheme: const IconThemeData(color: Colors.black),
        titleSpacing: 0,
        title:  Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "E-Commerce Platform",
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            Text(
              "Project Details & Progress",
              style: TextStyle(
                color: Colors.grey,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          const SizedBox(height: 8),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              children: List.generate(tabs.length, (index) {
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Row(
                      children: [
                        Text(tabs[index]),
                        if (badgeCounts[index] > 0) ...[
                          const SizedBox(width: 6),
                          CircleAvatar(
                            radius: 10,
                            backgroundColor: Colors.grey.shade800,
                            child: Text(
                              badgeCounts[index].toString(),
                              style: const TextStyle(fontSize: 11, color: Colors.white),
                            ),
                          )
                        ]
                      ],
                    ),
                    selected: selectedTabIndex == index,
                    selectedColor: Colors.grey.shade200,
                    backgroundColor: Colors.white,
                    labelStyle: TextStyle(
                      color: selectedTabIndex == index ? Colors.black : Colors.grey,
                      fontWeight: FontWeight.w500,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                      side: const BorderSide(color: Colors.grey),
                    ),
                    onSelected: (_) {
                      setState(() {
                        selectedTabIndex = index;
                      });
                    },
                  ),
                );
              }),
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: IndexedStack(
              index: selectedTabIndex,
              children: const [
                InfoTab(),
                TaskDashboard(),
                Center(child: Text("Agreements Tab")),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
class InfoTab extends StatelessWidget {
  const InfoTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
         Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("Project Manager", style: TextStyle(color: Colors.grey)),
            Text("Michael Chen", style: TextStyle(fontWeight: FontWeight.w500)),
          ],
        ),
        const SizedBox(height: 10),
         Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("Start Date", style: TextStyle(color: Colors.grey)),
            Text("1 Jan 2025", style: TextStyle(fontWeight: FontWeight.w500)),
          ],
        ),
        const SizedBox(height: 10),
         Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("Deadline", style: TextStyle(color: Colors.grey)),
            Text("30 Jun 2025", style: TextStyle(color: Colors.orange, fontWeight: FontWeight.w600)),
          ],
        ),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.deepPurple.shade50,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Progress", style: TextStyle(color: Colors.deepPurple)),
              const SizedBox(height: 6),
              Stack(
                children: [
                  Container(
                    height: 6,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.deepPurple.shade100,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  Container(
                    height: 6,
                    width: MediaQuery.of(context).size.width * 0.6,
                    decoration: BoxDecoration(
                      color: Colors.deepPurple,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              const Align(
                alignment: Alignment.centerRight,
                child: Text("62.95%", style: TextStyle(color: Colors.deepPurple)),
              )
            ],
          ),
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            _infoCard("20 h", "Estimated Time"),
            const SizedBox(width: 12),
            _infoCard("12 h", "Logged Time"),
          ],
        ),
        const SizedBox(height: 24),
        const Text("Team Members (3)", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        const SizedBox(height: 12),
        _memberTile("Alex Thompson", "Web Designer", "45h"),
        const SizedBox(height: 10),
        _memberTile("Alex Thompson", "Data Analyst", "45h"),
        const SizedBox(height: 10),
        _memberTile("Alex Thompson", "Data Analyst", "45h"),
      ],
    );
  }

  Widget _infoCard(String time, String label) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Text(time, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            const SizedBox(height: 4),
            Text(label, style: const TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }

  Widget _memberTile(String name, String role, String hours) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          const CircleAvatar(
            backgroundImage: NetworkImage('https://via.placeholder.com/150'),
            radius: 20,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(height: 4),
                Text(role, style: const TextStyle(color: Colors.grey)),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(hours, style: const TextStyle(fontWeight: FontWeight.bold)),
          )
        ],
      ),
    );
  }
}