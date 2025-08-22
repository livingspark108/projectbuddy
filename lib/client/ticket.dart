import 'package:flutter/material.dart';
import 'package:pjectbuddy/ticketdetail.dart';

void main() {
  runApp(MaterialApp(home: TicketScreen()));
}

class TicketScreen extends StatelessWidget {
  final List<Map<String, dynamic>> tickets = [
    {
      "title": "Authentication API Not Working",
      "platform": "E-Commerce Platform",
      "status": "Open",
      "date": "5 June 2025"
    },
    {
      "title": "Authentication API Not Working",
      "platform": "E-Commerce Platform",
      "status": "In Progress",
      "date": "5 June 2025"
    }
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        titleSpacing: 0,
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const BackButton(color: Colors.black),
        title: const Text("Ticket", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [
            const SizedBox(height: 10),
            _buildStatusFilter(),
            const SizedBox(height: 12),
            _buildSearchBar(),
            const SizedBox(height: 10),
            Expanded(
              child: ListView.builder(
                itemCount: tickets.length,
                itemBuilder: (context, index) {
                  return
                    GestureDetector(
                      onTap: () {
                    Navigator.push(context,MaterialPageRoute(builder: (context) => TicketDetailScreen()));

                  },child:
                    _buildTicketCard(tickets[index]));
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusFilter() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildFilterTab("All", 3, isActive: true),
        _buildFilterTab("Open", 2),
        _buildFilterTab("Closed", 1),
      ],
    );
  }

  Widget _buildFilterTab(String title, int count, {bool isActive = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: isActive ? Colors.grey.shade200 : Colors.grey.shade100,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
          const SizedBox(width: 6),
          Container(
            width: 24,
            height: 24,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: Colors.grey.shade300),
              shape: BoxShape.circle,
            ),
            child: Text("$count", style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500)),
          )
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Row(
      children: [
        Expanded(
          child: TextField(
            decoration: InputDecoration(
              hintText: "Search Task",
              prefixIcon: const Icon(Icons.search, color: Colors.grey),
              filled: true,
              fillColor: Colors.grey.shade100,
              contentPadding: const EdgeInsets.symmetric(vertical: 0),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(30),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ),
        const SizedBox(width: 10),
        Container(
          height: 46,
          width: 46,
          decoration: BoxDecoration(
            color: Colors.grey.shade100,
            shape: BoxShape.circle,
          ),
          child: IconButton(
            icon: const Icon(Icons.filter_list, color: Colors.black),
            onPressed: () {},
          ),
        )
      ],
    );
  }

  Widget _buildTicketCard(Map<String, dynamic> ticket) {
    final status = ticket['status'];
    Color bgColor;
    Color textColor;

    if (status == "Open") {
      bgColor = Colors.blue.shade100;
      textColor = Colors.blue;
    } else if (status == "In Progress") {
      bgColor = Colors.orange.shade100;
      textColor = Colors.orange;
    } else {
      bgColor = Colors.green.shade100;
      textColor = Colors.green;
    }

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child:
      Column(children:[
      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Main Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(ticket['title'], style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
                const SizedBox(height: 4),
                Text(ticket['platform'], style: const TextStyle(color: Colors.grey)),
                const SizedBox(height: 10),

              ],
            ),
          ),
          const SizedBox(width: 10),

          // Status
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              status,
              style: TextStyle(fontSize: 12, color: textColor, fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ), Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              "View Details →",
              style: TextStyle(color: Colors.deepPurple, fontWeight: FontWeight.w500),
            ),
            Text(
              "Raised: ${ticket['date']}",
              style: const TextStyle(color: Colors.grey, fontSize: 13),
            ),
          ],
        )
    ]));
  }
}
