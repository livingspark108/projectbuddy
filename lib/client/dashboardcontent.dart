import 'package:flutter/material.dart';



class DashboardContent extends StatelessWidget {
  const DashboardContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: PreferredSize(
        preferredSize: const Size.fromHeight(60),
    child: SafeArea(
    child: Container(
      height: 50,
    color: Colors.white,
    padding: const EdgeInsets.symmetric(horizontal: 16),
    child: Row(
    children: [
    Expanded(
    child: Text(
    "TechCorp Ltd - Home",
    style: const TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: Colors.black,
    ),
    overflow: TextOverflow.ellipsis,
    ),
    ),
    const Icon(Icons.settings, color: Colors.black),
    ],
    ),
    ),
    ),
    ),
    body: ListView(
      padding: const EdgeInsets.all(16),
      children: [


        _searchBar(),
        const SizedBox(height: 16),
        const Text("Welcome back, TechCorp Ltd",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 4),
        const Text("Track your projects and manage agreements"),
        const SizedBox(height: 16),
        _summaryCards(),
        const SizedBox(height: 20),
        _sectionHeader("Active Projects Overview"),
        const SizedBox(height: 10),
        _projectProgress("E-Commerce Platform", 75, 120, 0.63),
        _projectProgress("E-Commerce Platform", 75, 120, 0.93),
        _projectProgress("E-Commerce Platform", 75, 120, 0.32),
        const SizedBox(height: 20),
        _sectionHeader("Latest Activities"),
        const SizedBox(height: 10),
        _activityItem(
            "Task Completed",
            "Payment Gateway Integration completed by Alex Thompson",
            "2 hours ago",
            "Completed"),
        _activityItem(
            "Payment Completed",
            "Invoice #INV-001 payment has been approved",
            "4 hours ago",
            "Approved"),
      ],
    ));
  }

  Widget _searchBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
          color: Colors.grey.shade200,
          borderRadius: BorderRadius.circular(12)),
      child: const TextField(
        decoration: InputDecoration(
          icon: Icon(Icons.search),
          border: InputBorder.none,
          hintText: "Search Task",
        ),
      ),
    );
  }

  Widget _summaryCards() {
    return Column(
      children: [
        Row(
          children: [
            Expanded(child: _summaryCard("3", "Active Project", Colors.deepPurple.shade100)),
            SizedBox(width: 12),
            Expanded(child: _summaryCard("1", "Agreement Pending", Colors.orange.shade100)),
          ],
        ),
        SizedBox(height: 12),
        Row(
          children: [
            Expanded(child: _summaryCard("2", "Invoices Due", Colors.red.shade100)),
            SizedBox(width: 12),
            Expanded(child: _summaryCard("1", "Pending Approvals", Colors.blue.shade100)),
          ],
        ),
      ],
    );
  }



  Widget _summaryCard(String count, String label, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(count, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          Text(label, style: const TextStyle(fontSize: 14)),
        ],
      ),
    );
  }



  Widget _sectionHeader(String label) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        const Text("View all", style: TextStyle(color: Colors.blue)),
      ],
    );
  }

  Widget _projectProgress(String title, int used, int total, double prog) {
    return Container(
      padding: const EdgeInsets.all(12),
      margin: const EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text("$used hrs consumed / $total hrs total"),
          const SizedBox(height: 6),
          LinearProgressIndicator(value: prog, backgroundColor: Colors.grey.shade200, color: Colors.deepPurple),
          Align(
            alignment: Alignment.centerRight,
            child: Text("${(prog * 100).toStringAsFixed(2)}%", style: const TextStyle(fontSize: 12)),
          )
        ],
      ),
    );
  }

  Widget _activityItem(String title, String subtitle, String time, String status) {
    return Container(
      padding: const EdgeInsets.all(12),
      margin: const EdgeInsets.symmetric(vertical: 4),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
      child: Row(
        children: [
          Icon(
            title.contains("Task") ? Icons.task_alt : Icons.receipt_long,
            size: 30,
            color: Colors.grey.shade600,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text(subtitle, style: const TextStyle(fontSize: 13)),
                const SizedBox(height: 4),
                Text(time, style: const TextStyle(fontSize: 12, color: Colors.grey)),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
            decoration: BoxDecoration(
              color: status == "Approved" ? Colors.green.shade100 : Colors.blue.shade100,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Text(status, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
          )
        ],
      ),
    );
  }
}
