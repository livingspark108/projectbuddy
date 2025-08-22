import 'package:flutter/material.dart';
import 'package:pjectbuddy/projecttaskdetail.dart';
import 'package:pjectbuddy/ticketdetail.dart';

void main() {
  runApp(MaterialApp(
    home: TicketScreen(),
    debugShowCheckedModeBanner: false,
  ));
}

class TicketScreen extends StatefulWidget {
  @override
  _TicketScreenState createState() => _TicketScreenState();
}

class _TicketScreenState extends State<TicketScreen> {
  int selectedFilterIndex = 0;

  final List<Map<String, dynamic>> filters = [
    {'label': 'All', 'count': 3},
    {'label': 'Open', 'count': 2},
    {'label': 'Closed', 'count': 1},
  ];

  final List<Map<String, String>> tickets = [
    {
      "title": "Authentication API Not Working",
      "subtitle": "E -Commerce Platform",
      "status": "Open",
      "raised": "5 June 2025"
    },
    {
      "title": "Authentication API Not Working",
      "subtitle": "E -Commerce Platform",
      "status": "Open",
      "raised": "5 June 2025"
    },
    {
      "title": "Authentication API Not Working",
      "subtitle": "E -Commerce Platform",
      "status": "In Progress",
      "raised": "5 June 2025"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Ticket', style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: Icon(Icons.arrow_back, color: Colors.black),
      ),
      backgroundColor: Colors.white,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [
            SizedBox(height: 8),

            // Filter Chips
            Container(
              height: 40,
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: List.generate(filters.length, (index) {
                  final selected = selectedFilterIndex == index;
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedFilterIndex = index;
                      });
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: selected ? Colors.white : Colors.transparent,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        children: [
                          Text(filters[index]['label'],
                              style: TextStyle(
                                  color: Colors.black,
                                  fontWeight:
                                  selected ? FontWeight.w600 : FontWeight.w400)),
                          SizedBox(width: 4),
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: Colors.grey.shade300,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              filters[index]['count'].toString(),
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.black87,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ),
            ),

            SizedBox(height: 16),

            // Search bar
            Row(
              children: [
                Expanded(
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    height: 45,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.search, color: Colors.grey),
                        SizedBox(width: 8),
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

               GestureDetector( onTap: () async {
                 showFilterDialog(context);


               },child:
                Container(
                  height: 45,
                  width: 45,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(22.5),
                  ),
                  child: Icon(Icons.filter_alt_outlined, color: Colors.black),
                ))
              ],
            ),

            SizedBox(height: 16),

            // Ticket Cards
              Expanded(
                child: ListView.separated(
                  itemCount: tickets.length,
                  separatorBuilder: (context, index) => SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final ticket = tickets[index];
                    return

                      GestureDetector(
                        onTap: () {
                      Navigator.push(context,MaterialPageRoute(builder: (context) => TicketDetailScreen()));

                    },child:

                      Container(
                      padding: EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(color: Colors.grey.shade300),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Title and Status
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  ticket["title"]!,
                                  style: TextStyle(
                                      fontSize: 16, fontWeight: FontWeight.bold),
                                ),
                              ),
                              StatusChip(status: ticket["status"]!),
                            ],
                          ),
                          SizedBox(height: 4),
                          Text(ticket["subtitle"]!,
                              style: TextStyle(color: Colors.grey.shade600)),

                          SizedBox(height: 12),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Text("View Details",
                                      style: TextStyle(
                                          color: Colors.black,
                                          fontWeight: FontWeight.w500)),
                                  Icon(Icons.arrow_right_alt, size: 18),
                                ],
                              ),
                              Text("Raised: ${ticket["raised"]}",
                                  style: TextStyle(color: Colors.grey)),
                            ],
                          )
                        ],
                      ),
                    ));
                  },
                ),
              )
          ],
        ),
      ),
    );
  }
}

// Status Label Widget
class StatusChip extends StatelessWidget {
  final String status;

  StatusChip({required this.status});

  @override
  Widget build(BuildContext context) {
    Color backgroundColor;
    Color textColor;

    switch (status.toLowerCase()) {
      case 'open':
        backgroundColor = Colors.blue.shade100;
        textColor = Colors.blue.shade800;
        break;
      case 'in progress':
        backgroundColor = Colors.orange.shade100;
        textColor = Colors.orange.shade800;
        break;
      case 'closed':
        backgroundColor = Colors.green.shade100;
        textColor = Colors.green.shade800;
        break;
      default:
        backgroundColor = Colors.grey.shade200;
        textColor = Colors.grey;
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        status,
        style: TextStyle(color: textColor, fontSize: 12),
      ),
    );
  }
}
void showFilterDialog(BuildContext context) {
  String? selectedSort;
  String? selectedPriority;

  showDialog(
    context: context,
    builder: (BuildContext context) {
      return StatefulBuilder(
        builder: (context, setState) {
          return Dialog(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Filter", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        IconButton(
                          icon: Icon(Icons.close),
                          onPressed: () => Navigator.pop(context),
                        ),
                      ],
                    ),
                    SizedBox(height: 12),
                    Text("Date", style: TextStyle(fontWeight: FontWeight.w500)),
                    SizedBox(height: 8),
                    GestureDetector(
                      onTap: () async {
                        DateTime? date = await showDatePicker(
                          context: context,
                          initialDate: DateTime.now(),
                          firstDate: DateTime(2000),
                          lastDate: DateTime(2100),
                        );
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey.shade300),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text("Select the date", style: TextStyle(fontWeight: FontWeight.w600)),
                            Icon(Icons.calendar_today, size: 20),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 20),
                    Text("Sort by", style: TextStyle(fontWeight: FontWeight.w500)),
                    SizedBox(height: 8),
                    ...["Recommended", "Newest", "Oldest"].map((item) {
                      return _optionTile(
                        label: item,
                        selected: selectedSort == item,
                        onTap: () => setState(() => selectedSort = item),
                      );
                    }),
                    SizedBox(height: 16),
                    Text("Priority", style: TextStyle(fontWeight: FontWeight.w500)),
                    SizedBox(height: 8),
                    ...["High", "Medium", "Low"].map((item) {
                      return _optionTile(
                        label: item,
                        selected: selectedPriority == item,
                        onTap: () => setState(() => selectedPriority = item),
                      );
                    }),
                    SizedBox(height: 24),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () {
                              setState(() {
                                selectedSort = null;
                                selectedPriority = null;
                              });
                            },
                            style: OutlinedButton.styleFrom(
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                              padding: EdgeInsets.symmetric(vertical: 14),
                            ),
                            child: Text("Reset", style: TextStyle(fontWeight: FontWeight.w500)),
                          ),
                        ),
                        SizedBox(width: 12),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () => Navigator.pop(context),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.black,
                              padding: EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                            ),
                            child: Text("Done", style: TextStyle(fontWeight: FontWeight.w500)),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      );
    },
  );
}

Widget _optionTile({
  required String label,
  required bool selected,
  required VoidCallback onTap,
}) {
  return GestureDetector(
    onTap: onTap,
    child: Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 14, horizontal: 12),
      margin: EdgeInsets.symmetric(vertical: 4),
      decoration: BoxDecoration(
        color: selected ? Colors.grey.shade300 : Colors.grey.shade100,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(label, style: TextStyle(fontSize: 14)),
    ),
  );
}