import 'package:flutter/material.dart';



class TaskDashboard extends StatefulWidget {
  const TaskDashboard({super.key});

  @override
  State<TaskDashboard> createState() => _TaskDashboardState();
}

class _TaskDashboardState extends State<TaskDashboard> {
  int selectedFilter = 0;
  final List<String> filters = ['All', 'Pending', 'WIP', 'Completed'];
  final List<int> filterCounts = [3, 1, 1, 1];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildFilterChips(),
            _buildSearchBar(),
            Expanded(child: _buildTaskList()),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterChips() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.all(12),
      child: Row(
        children: List.generate(filters.length, (index) {
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: ChoiceChip(
              label: Row(
                children: [
                  Text(filters[index]),
                  const SizedBox(width: 4),
                  CircleAvatar(
                    radius: 9,
                    backgroundColor: Colors.grey.shade300,
                    child: Text(
                      filterCounts[index].toString(),
                      style: const TextStyle(fontSize: 11),
                    ),
                  ),
                ],
              ),
              selected: selectedFilter == index,
              selectedColor: Colors.black,
              labelStyle: TextStyle(
                color: selectedFilter == index ? Colors.white : Colors.black,
              ),
              onSelected: (_) => setState(() => selectedFilter = index),
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search Project',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.filter_alt_outlined),
          )
        ],
      ),
    );
  }

  Widget _buildTaskList() {
    return ListView(
      padding: const EdgeInsets.all(12),
      children: [
        _buildTaskCard(
          title: "Payment Gateway Integration",
          progress: 50,
          time: "45 mins",
          priority: "High Priority",
          priorityColor: Colors.red.shade100,
          status: "Completed",
          statusColor: Colors.green.shade200,
        ),
        const SizedBox(height: 12),
        _buildTaskCard(
          title: "Home Page Design",
          progress: 50,
          time: "45 mins",
          priority: "Moderate",
          priorityColor: Colors.orange.shade100,
          status: "Pending",
          statusColor: Colors.grey.shade300,
        ),
      ],
    );
  }

  Widget _buildTaskCard({
    required String title,
    required int progress,
    required String time,
    required String priority,
    required Color priorityColor,
    required String status,
    required Color statusColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(Icons.radio_button_checked, size: 16, color: Colors.purple),
              const SizedBox(width: 4),
              Text("$progress%"),
              const SizedBox(width: 16),
              const Icon(Icons.access_time, size: 16),
              const SizedBox(width: 4),
              Text(time),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              _badge(priority, priorityColor),
              const SizedBox(width: 8),
              _badge(status, statusColor),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              _userAvatars(),
              const Spacer(),
              TextButton(
                onPressed: () {},
                child: const Text(
                  "View Details →",
                  style: TextStyle(color: Colors.deepPurple),
                ),
              )
            ],
          )
        ],
      ),
    );
  }

  Widget _badge(String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(label, style: const TextStyle(fontSize: 12)),
    );
  }

  Widget _userAvatars() {
    return Row(
      children: [
        ...List.generate(2, (index) {
          return Container(
            margin: const EdgeInsets.only(right: 4),
            padding: const EdgeInsets.all(1),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 2),
            ),
            child: CircleAvatar(
              radius: 14,
              backgroundImage: NetworkImage(
                'https://randomuser.me/api/portraits/men/${index + 10}.jpg',
              ),
            ),
          );
        }),
        const SizedBox(width: 4),
        const Text("+1", style: TextStyle(fontWeight: FontWeight.w500))
      ],
    );
  }
}
