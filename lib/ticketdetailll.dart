import 'package:flutter/material.dart';
import 'package:pjectbuddy/raiseticket.dart';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: TicketDetailsScreen(),
  ));
}

class TicketDetailsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text("Ticket Details"),
        leading: BackButton(),
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16, top: 14),
            child: Chip(
              label: Text('Open', style: TextStyle(color: Colors.blue)),
              backgroundColor: Colors.blue.withOpacity(0.1),
              shape: StadiumBorder(),
              padding: EdgeInsets.symmetric(horizontal: 10),
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
          )
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: EdgeInsets.all(16),
              children: [
                _ticketInfo(),
                SizedBox(height: 20),
                Text("Communication Thread",
                    style:
                    TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                SizedBox(height: 12),
                _chatBubble(
                  isUser: false,
                  name: "Jhon Dow",
                  time: "32 minutes ago",
                  message:
                  "I need clarification on the user authentication flow. Should we implement QAuth or Stick with email/password",
                  attachments: ["Brand-guide.pdf", "Brand-guide.pdf"],
                ),
                _chatBubble(
                  isUser: true,
                  name: "You",
                  time: "32 minutes ago",
                  message:
                  "I need clarification on the user authentication flow. Should we implement QAuth or Stick with email/password",
                  attachments: ["Brand-guide.pdf", "Brand-guide.pdf"],
                ),
              ],
            ),
          ),
          _inputBox(),
          _resolveButton(context),
        ],
      ),
    );
  }

  Widget _ticketInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _infoRow("Task", "User Login Implementation"),
        _infoRow("Project", "E-Commerce Platform"),
        _infoRow("Raised Date", "10 June 2025"),
        _infoRow("Ticket ID", "TK0001"),
        _infoRow(
          "Description",
          "The authentication API is returning 500 errors intermittently. Need urgent assistance from the client to resolve this issue.",
        ),
      ],
    );
  }

  Widget _infoRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6.0),
      child: RichText(
        text: TextSpan(
          style: TextStyle(color: Colors.black, fontSize: 14),
          children: [
            TextSpan(
              text: "$title: ",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            TextSpan(text: value),
          ],
        ),
      ),
    );
  }

  Widget _chatBubble({
    required bool isUser,
    required String name,
    required String time,
    required String message,
    required List<String> attachments,
  }) {
    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        constraints: BoxConstraints(maxWidth: 300),
        margin: EdgeInsets.symmetric(vertical: 8),
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isUser ? Colors.purple.shade50 : Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(16),
            topRight: Radius.circular(16),
            bottomLeft: Radius.circular(isUser ? 16 : 0),
            bottomRight: Radius.circular(isUser ? 0 : 16),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 4,
              offset: Offset(0, 2),
            )
          ],
        ),
        child: Column(
          crossAxisAlignment:
          isUser ? CrossAxisAlignment.end : CrossAxisAlignment.start,
          children: [
            Text(name,
                style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                    color: Colors.black)),
            SizedBox(height: 4),
            Text(time, style: TextStyle(color: Colors.grey, fontSize: 12)),
            SizedBox(height: 10),
            Text(message, style: TextStyle(fontSize: 14)),
            SizedBox(height: 10),
            if (attachments.isNotEmpty)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Attachments",
                      style:
                      TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
                  SizedBox(height: 6),
                  ...attachments.map((file) => _attachmentCard(file)).toList(),
                ],
              )
          ],
        ),
      ),
    );
  }

  Widget _attachmentCard(String fileName) {
    return Container(
      margin: EdgeInsets.only(top: 6),
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Icon(Icons.insert_drive_file, color: Colors.deepPurple),
          SizedBox(width: 8),
          Expanded(child: Text(fileName, overflow: TextOverflow.ellipsis)),
        ],
      ),
    );
  }

  Widget _inputBox() {
    return Container(
      color: Colors.white,
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: "Add your response...",
                border: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(12),
                ),
                contentPadding: EdgeInsets.symmetric(horizontal: 12),
              ),
            ),
          ),
          SizedBox(width: 8),
          IconButton(
            icon: Icon(Icons.attach_file),
            onPressed: () {},
          ),
          IconButton(
            icon: Icon(Icons.send),
            onPressed: () {},
          ),
        ],
      ),
    );
  }

  Widget _resolveButton(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(12),
      color: Colors.white,
      child: ElevatedButton(
        onPressed: () {
          Navigator.push(context,MaterialPageRoute(builder: (context) => RaiseTicketScreen()));



        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.green,
          padding: EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        child: Text("Mark as Resolved", style: TextStyle(fontSize: 16)),
      ),
    );
  }
}
