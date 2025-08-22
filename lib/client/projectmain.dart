import 'package:flutter/material.dart';
import 'package:pjectbuddy/client/project.dart';

class ProjectListScreen extends StatefulWidget {
  const ProjectListScreen({Key? key}) : super(key: key);

  @override
  State<ProjectListScreen> createState() => _ProjectListScreenState();
}

class _ProjectListScreenState extends State<ProjectListScreen> {
  int selectedTabIndex = 0;

  final List<String> tabs = ["All Projects", "Active", "Pending"];
  final List<int> tabCounts = [12, 6, 6];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _buildTabs(),
            const SizedBox(height: 16),
            _buildSearchBar(),
            const SizedBox(height: 16),
            _buildProjectCard(
              title: "E-Commerce Platform",
              hours: "75h / 120h",
              daysLeft: "15 days left",
              manager: "Michael Chen",
              progress: 0.5,
            ),
            _buildProjectCard(
              title: "Mobile Banking App",
              hours: "180h / 200h",
              daysLeft: "5 days left",
              manager: "Michael Chen",
              progress: 0.5,
            ),
            _buildProjectCard(
              title: "CRM Dashboard",
              hours: "25h / 80h",
              daysLeft: "15 days left",
              manager: "Michael Chen",
              progress: 0.5,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTabs() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: List.generate(tabs.length, (index) {
        final isSelected = index == selectedTabIndex;
        return Padding(
          padding: const EdgeInsets.only(right: 8),
          child: ChoiceChip(
            label: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(tabs[index], style: TextStyle(color: isSelected ? Colors.black : Colors.black87)),
                const SizedBox(width: 6),
                CircleAvatar(
                  radius: 10,
                  backgroundColor: Colors.grey.shade200,
                  child: Text(
                    tabCounts[index].toString(),
                    style: const TextStyle(fontSize: 12, color: Colors.black),
                  ),
                ),
              ],
            ),
            selected: isSelected,
            backgroundColor: Colors.grey.shade100,
            selectedColor: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
            onSelected: (_) {
              setState(() => selectedTabIndex = index);
            },
          ),
        );
      }),
    );
  }

  Widget _buildSearchBar() {
    return Row(
      children: [
        Expanded(
          child: TextField(
            decoration: InputDecoration(
              hintText: "Search Project",
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              prefixIcon: const Icon(Icons.search),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(30)),
              filled: true,
              fillColor: Colors.grey.shade100,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Container(
          decoration: BoxDecoration(
            color: Colors.grey.shade100,
            shape: BoxShape.circle,
          ),
          child: IconButton(
            icon: const Icon(Icons.filter_alt_outlined),
            onPressed: () {},
          ),
        ),
      ],
    );
  }

  Widget _buildProjectCard({
    required String title,
    required String hours,
    required String daysLeft,
    required String manager,
    required double progress,
  }) {
    return

      GestureDetector(
        onTap: () async {

          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => ProjectDetailsScreen()),
          );
    },child:

      Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade200),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(title,
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.w600)),
              ),
              Row(
                children: [
                  const Text("50%", style: TextStyle(fontWeight: FontWeight.w500)),
                  const SizedBox(width: 6),
                  Container(
                    width: 18,
                    height: 18,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.deepPurple),
                      shape: BoxShape.circle,
                    ),
                  )
                ],
              )
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(Icons.access_time, size: 16),
              const SizedBox(width: 4),
              Text(hours),
              const SizedBox(width: 16),
              const Icon(Icons.calendar_today, size: 16, color: Colors.orange),
              const SizedBox(width: 4),
              Text(daysLeft, style: const TextStyle(color: Colors.orange)),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              const Text("Manager: "),
              Text(manager,
                  style: const TextStyle(fontWeight: FontWeight.w500)),
              const Spacer(),
              TextButton(
                onPressed: () {},
                child:  Row(
                  children: [
                    Text("View Details",
                        style: TextStyle(color: Colors.deepPurple)),
                    SizedBox(width: 4),
                    Icon(Icons.arrow_forward, size: 16, color: Colors.deepPurple),
                  ],
                ),
              )
            ],
          ),
        ],
      ),
    ));
  }
}
