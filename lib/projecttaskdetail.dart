import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    home: PaymentGatewayScreen(),
    debugShowCheckedModeBanner: false,
  ));
}

class PaymentGatewayScreen extends StatefulWidget {
  @override
  _PaymentGatewayScreenState createState() => _PaymentGatewayScreenState();
}

class _PaymentGatewayScreenState extends State<PaymentGatewayScreen> {
  int selectedTabIndex = 0;
  final tabs = ['Info', 'Comments', 'Tickets'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: Icon(Icons.arrow_back, color: Colors.black),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Payment Gateway Integrati...",
                style: TextStyle(color: Colors.black, fontSize: 16)),
            Text("E -Commerce Platform",
                style: TextStyle(color: Colors.grey, fontSize: 12)),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.play_arrow, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          SizedBox(height: 8),

          // Pill-style tabs
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Container(
              height: 40,
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Row(
                children: List.generate(tabs.length, (index) {
                  final selected = index == selectedTabIndex;
                  return Expanded(
                    child: GestureDetector(
                      onTap: () => setState(() {
                        selectedTabIndex = index;
                      }),
                      child: Container(
                        decoration: BoxDecoration(
                          color: selected ? Colors.white : Colors.transparent,
                          borderRadius: BorderRadius.circular(24),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          tabs[index],
                          style: TextStyle(
                            color: selected ? Colors.black : Colors.grey,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),
          ),

          SizedBox(height: 16),

          // Tab views
          Expanded(
            child: IndexedStack(
              index: selectedTabIndex,
              children: [
                InfoTab(),
                Center(child: Text("Comments")),
                Center(child: Text("Tickets")),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class InfoTab extends StatelessWidget {
  final notes = List.generate(5, (index) => {
    "title": "API Integration",
    "description":
    "Successfully integrated Stripe API. Need to test edge cases for failed payments.",
    "timestamp": "5 Jun 2025, 12:30"
  });

  final attachments = [
    {"name": "Payment flow diagram.pdf", "size": "2.4 MB"},
    {"name": "API Documentation.pdf", "size": "1.8 MB"},
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Logged time and priority
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Logged:\n12h 46m",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Row(
                    children: [
                      Icon(Icons.circle, size: 10, color: Colors.orange),
                      SizedBox(width: 5),
                      Text("High Priority", style: TextStyle(color: Colors.orange)),
                    ],
                  ),
                  SizedBox(height: 4),
                  Text("Due Date: 30 Jun 2025",
                      style: TextStyle(color: Colors.black)),
                ],
              )
            ],
          ),

          SizedBox(height: 24),

          // Notes section
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Notes (${notes.length})",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ElevatedButton(
                onPressed: () {},
                child: Text("New Note"),
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 12),

          // Notes Grid
          GridView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: notes.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.9,
            ),
            itemBuilder: (context, index) {
              final note = notes[index];
              return Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Grey header
                    Container(
                      padding:
                      EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        note["title"]!,
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 13,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                    SizedBox(height: 8),

                    // Description
                    Expanded(
                      child: Text(
                        note["description"]!,
                        style: TextStyle(fontSize: 13, color: Colors.black87),
                      ),
                    ),
                    SizedBox(height: 8),

                    // Timestamp
                    Text(
                      note["timestamp"]!,
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ),
              );
            },
          ),

          SizedBox(height: 16),
          Center(child: Text("Show more", style: TextStyle(color: Colors.grey))),
          SizedBox(height: 24),

          // Attachments section
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Attachments (${attachments.length})",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ElevatedButton(
                onPressed: () {},
                child: Text("Add Attachment"),
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 12),

          // List of attachments
          Column(
            children: attachments.map((attachment) {
              return ListTile(
                leading: Icon(Icons.insert_drive_file, color: Colors.deepPurple),
                title: Text(attachment["name"]!),
                subtitle: Text(attachment["size"]!),
                trailing: IconButton(
                  icon: Icon(Icons.close),
                  onPressed: () {},
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
