import 'package:flutter/material.dart';

class LeaveScreen extends StatefulWidget {
  @override
  _LeaveScreenState createState() => _LeaveScreenState();
}

class _LeaveScreenState extends State<LeaveScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  String? _selectedLeaveType;
  DateTimeRange? _selectedRange;
  final TextEditingController _reasonCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  _pickDateRange() async {
    final now = DateTime.now();
    final picked = await showDateRangePicker(
      context: context,
      firstDate: now.subtract(Duration(days: 365)),
      lastDate: now.add(Duration(days: 365)),
      initialDateRange: _selectedRange,
    );
    if (picked != null) setState(() => _selectedRange = picked);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _reasonCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final leaveTypes = ['Casual Leave', 'Sick Leave', 'Earned Leave'];

    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: Column(
          children: [
            // Back + Title
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  IconButton(
                    icon: Icon(Icons.arrow_back_ios_new_rounded),
                    onPressed: () => Navigator.pop(context),
                  ),
                  SizedBox(width: 8),
                  Text(
                    'Leave',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),

            // Tabs
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: TabBar(
                  controller: _tabController,
                  indicator: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  labelColor: Colors.black,
                  unselectedLabelColor: Colors.black54,
                  tabs: [
                    Tab(text: 'Apply Leave'),
                    Tab(text: 'History'),
                  ],
                ),
              ),
            ),

            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  // APPLY LEAVE FORM
                  SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Leave Type', style: TextStyle(fontWeight: FontWeight.w500)),
                        SizedBox(height: 6),
                        DropdownButtonFormField<String>(
                          value: _selectedLeaveType,
                          hint: Text('Select leave type'),
                          items: leaveTypes
                              .map((t) => DropdownMenuItem(value: t, child: Text(t)))
                              .toList(),
                          decoration: _inputDecoration(),
                          onChanged: (v) => setState(() => _selectedLeaveType = v),
                        ),

                        SizedBox(height: 16),
                        Text('Duration', style: TextStyle(fontWeight: FontWeight.w500)),
                        SizedBox(height: 6),
                        GestureDetector(
                          onTap: _pickDateRange,
                          child: AbsorbPointer(
                            child: TextFormField(
                              decoration: _inputDecoration(
                                hint: _selectedRange == null
                                    ? 'Select the Leave Duration'
                                    : '${_selectedRange!.start.toLocal().toString().split(' ')[0]} — ${_selectedRange!.end.toLocal().toString().split(' ')[0]}',
                                suffixIcon: Icon(Icons.calendar_today_outlined),
                              ),
                            ),
                          ),
                        ),

                        SizedBox(height: 16),
                        Text('Reason', style: TextStyle(fontWeight: FontWeight.w500)),
                        SizedBox(height: 6),
                        TextField(
                          controller: _reasonCtrl,
                          maxLines: 5,
                          decoration: _inputDecoration(hint: 'Write here'),
                        ),

                        SizedBox(height: 32),
                        // Apply Button
                        SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.black,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              elevation: 6,
                              shadowColor: Colors.black26,
                            ),
                            child: Text('Apply for leave', style: TextStyle(fontSize: 16)),
                          ),
                        ),
                      ],
                    ),
                  ),
                  LeaveHistoryScreen(),
                  // HISTORY TAB PLACEHOLDER
                  Center(child: Text('Leave History')),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  InputDecoration _inputDecoration({String? hint, Widget? suffixIcon}) {
    return InputDecoration(
      hintText: hint,
      filled: true,
      fillColor: Colors.white,
      suffixIcon: suffixIcon,
      contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 18),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey.shade300),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey.shade300),
      ),
    );
  }

  Widget _navItem(IconData icon, String label, {bool active = false}) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: active ? Colors.deepPurple : Colors.black54),
        SizedBox(height: 4),
        Text(label, style: TextStyle(color: active ? Colors.deepPurple : Colors.black54, fontSize: 12)),
      ],
    );
  }

  Widget _centerAddButton() {
    return Container(
      height: 50,
      width: 50,
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [Colors.purple.shade200, Colors.pink.shade200]),
        shape: BoxShape.circle,
      ),
      child: Center(
        child: Container(
          height: 46,
          width: 46,
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: Colors.purple.shade100, width: 1.5),
            shape: BoxShape.circle,
          ),
          child: Icon(Icons.add, color: Colors.deepPurple),
        ),
      ),
    );
  }
}

class LeaveHistoryScreen extends StatelessWidget {
  final List<Map<String, dynamic>> leaveData = [
    {
      'type': 'Sick Leave',
      'from': '5 Jun 2025',
      'to': '15 Jun 2025',
      'reason': 'Fever and flu symptoms',
      'appliedOn': '4 June 2025',
      'remarks':
      'Get well soon! Make sure to rest properlyGet well soon! Make sure to rest properlyGet well soon! Make sure to rest properlyGet well soon! Make sure to rest properly',
      'status': 'Approved',
    },
    {
      'type': 'Sick Leave',
      'from': '5 Jun 2025',
      'to': '15 Jun 2025',
      'reason': 'Fever and flu symptoms',
      'appliedOn': '4 June 2025',
      'remarks': 'Get well soon! Make sure to rest properly',
      'status': 'Rejected',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Leave History", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                DropdownButton<String>(
                  value: "This month",
                  items: ["This month", "Last month"]
                      .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                      .toList(),
                  onChanged: (_) {},
                  underline: SizedBox(),
                )
              ],
            ),
            SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: leaveData.length,
                itemBuilder: (context, index) {
                  final leave = leaveData[index];
                  return _leaveCard(leave);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _leaveCard(Map<String, dynamic> leave) {
    bool isApproved = leave['status'] == 'Approved';
    Color statusColor = isApproved ? Colors.green.shade100 : Colors.red.shade100;
    Color textColor = isApproved ? Colors.green : Colors.red;

    return Container(
      margin: EdgeInsets.only(bottom: 16),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.sentiment_dissatisfied, size: 28),
              SizedBox(width: 8),
              Text(leave['type'], style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              Spacer(),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: statusColor,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  leave['status'],
                  style: TextStyle(color: textColor, fontWeight: FontWeight.w600),
                ),
              )
            ],
          ),
          SizedBox(height: 4),
          Text('${leave['from']} to ${leave['to']}', style: TextStyle(color: Colors.grey.shade700)),
          SizedBox(height: 12),
          _infoRow("Reason", leave['reason'], bold: true),
          if (isApproved)
            _infoRow("Applied on", leave['appliedOn']),
          _infoRow("Admin Remarks", leave['remarks']),
          if (!isApproved)
            _infoRow("Applied on", leave['appliedOn']),
        ],
      ),
    );
  }

  Widget _infoRow(String title, String value, {bool bold = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: TextStyle(color: Colors.grey.shade600, fontSize: 13)),
          SizedBox(height: 2),
          Text(
            value,
            style: TextStyle(fontWeight: bold ? FontWeight.bold : FontWeight.normal),
          ),
        ],
      ),
    );
  }
}
