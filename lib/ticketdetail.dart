import 'package:flutter/material.dart';
import 'package:pjectbuddy/ticketdetailll.dart';

void main() {
  runApp(MaterialApp(
    home: TicketDetailScreen(),
    debugShowCheckedModeBanner: false,
  ));
}

class TicketDetailScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("User Login Implementation",
                style: TextStyle(color: Colors.black, fontSize: 18, fontWeight: FontWeight.bold)),
            Text("E-Commerce Platform",
                style: TextStyle(color: Colors.grey.shade600, fontSize: 14)),
          ],
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: Icon(Icons.arrow_back, color: Colors.black),
        actions: [

        ],
        toolbarHeight: 70,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(right: 12.0),
              child: StatusChip(status: 'Open'),
            ),
            DetailRow(label: "Task", value: "User Login Implementation"),
            DetailRow(label: "Project", value: "E-Commerce Platform"),
            DetailRow(label: "Raised Date", value: "10 June 2025"),
            DetailRow(label: "Ticket ID", value: "TK0001"),
            SizedBox(height: 12),
            Text("Description", style: TextStyle(color: Colors.grey.shade600)),
            SizedBox(height: 4),
            Text(
              "THe authentication API is returning 500 errors intermittently. Need urgent assistance from the client to resolve this issue.",
              style: TextStyle(fontSize: 14, color: Colors.black),
            ),
            SizedBox(height: 24),
            Divider(thickness: 1.2, color: Colors.grey.shade300),
            SizedBox(height: 12),

            // Communication Thread
            Text("Communication Thread",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
            SizedBox(height: 4),
            Text("No response yet", style: TextStyle(color: Colors.grey)),

            SizedBox(height: 12),

            // Input box
            Container(
              height: 200,
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(12),
              ),
              padding: EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Text input at top
                  Expanded(
                    child: TextField(
                      maxLines: null,
                      decoration: InputDecoration(
                        hintText: "Add your query here.",
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                  SizedBox(height: 8),
                  // Attach + Send button aligned right
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Icon(Icons.attach_file_outlined, color: Colors.black54),
                      SizedBox(width: 12),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.black,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text("Send", style: TextStyle(color: Colors.white)),
                      ),
                    ],
                  ),
                ],
              ),
            ),


            SizedBox(height: 24),

            // Mark as Resolved button

          ],
        ),
      ),
    );
  }
}

// Reusable detail row
class DetailRow extends StatelessWidget {
  final String label;
  final String value;

  const DetailRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 100,
            child: Text(
              label,
              style: TextStyle(color: Colors.grey.shade600),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: TextStyle(fontWeight: FontWeight.w500),
            ),
          )
        ],
      ),
    );
  }
}

// Status badge widget
class StatusChip extends StatelessWidget {
  final String status;

  const StatusChip({required this.status});

  @override
  Widget build(BuildContext context) {
    Color backgroundColor = Colors.blue.shade100;
    Color textColor = Colors.blue.shade800;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        status,
        style: TextStyle(color: textColor, fontSize: 12),
      ),
    );
  }
}
