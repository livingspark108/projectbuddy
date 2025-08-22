import 'package:flutter/material.dart';
import 'package:pjectbuddy/client/invoicedetail.dart';

void main() => runApp(MaterialApp(home: InvoiceScreen()));

class InvoiceScreen extends StatelessWidget {
  final List<Map<String, dynamic>> projects = List.generate(
    4,
        (index) => {
      "name": "E-Commerce Platform",
      "invoices": 4,
      "paid": 22500,
      "due": 29500,
    },
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        backgroundColor: Colors.white,
        elevation: 0,
        leading: null, // 👈 This removes the back arrow
        title:

        Padding(padding:EdgeInsets.all(10),child:

        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              "Invoice & Payment",
              style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 4),
            Text(
              "Select the project to view related invoices.",
              style: TextStyle(fontSize: 13, color: Colors.grey),
            ),
          ],
        ),
      )),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [
            const SizedBox(height: 10),
            _buildSearchBar(context),
            const SizedBox(height: 10),
            Expanded(
              child: ListView.builder(
                itemCount: projects.length,
                itemBuilder: (context, index) {
                  final project = projects[index];
                  return

                    GestureDetector(
                      onTap: () {
                    Navigator.push(context,MaterialPageRoute(builder: (context) => InvoiceDetailsScreen()));

                  },child:
                    _buildInvoiceCard(
                    name: project["name"],
                    invoiceCount: project["invoices"],
                    paid: project["paid"],
                    due: project["due"],
                  ));
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchBar(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: TextField(
            decoration: InputDecoration(
              contentPadding: const EdgeInsets.symmetric(horizontal: 16),
              hintText: "Search Project",
              hintStyle: const TextStyle(color: Colors.grey),
              filled: true,
              fillColor: Colors.grey.shade100,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(24),
                borderSide: BorderSide.none,
              ),
              prefixIcon: const Icon(Icons.search, color: Colors.grey),
            ),
          ),
        ),
        const SizedBox(width: 8),

    GestureDetector(
    onTap: () {


    },child:

        Container(
          decoration: BoxDecoration(
            color: Colors.grey.shade100,
            shape: BoxShape.circle,
          ),
          child: IconButton(
            icon: const Icon(Icons.filter_list_alt, color: Colors.black),
            onPressed: () {

              showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
                ),
                builder: (context) => FilterBottomSheet(),
              );
            },
          ),
        )
      ),
    ]);
  }

  Widget _buildInvoiceCard({
    required String name,
    required int invoiceCount,
    required int paid,
    required int due,
  }) {
    return


      Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(name, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
          const SizedBox(height: 4),
          Text("Invoices: $invoiceCount", style: const TextStyle(color: Colors.grey)),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _amountSection("Paid", paid, Icons.check_circle_outline, Colors.green),
              _amountSection("Due", due, Icons.access_time, Colors.orange),
            ],
          )
        ],
      ),
    );
  }

  Widget _amountSection(String label, int amount, IconData icon, Color color) {
    return Row(
      children: [
        Icon(icon, size: 16, color: color),
        const SizedBox(width: 4),
        Text(label, style: TextStyle(color: color, fontWeight: FontWeight.w500)),
        const SizedBox(width: 8),
        Text("₹${amount.toString()}", style: const TextStyle(fontWeight: FontWeight.bold)),
      ],
    );
  }
}

class FilterBottomSheet extends StatefulWidget {
  @override
  _FilterBottomSheetState createState() => _FilterBottomSheetState();
}

class _FilterBottomSheetState extends State<FilterBottomSheet> {
  DateTime? selectedDate;
  String sortBy = 'Recommended';
  String status = '';

  void _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() {
        selectedDate = picked;
      });
    }
  }

  Widget _optionButton(String label, String groupValue, void Function(String) onChanged) {
    final isSelected = label == groupValue;
    return GestureDetector(
      onTap: () => onChanged(label),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
        margin: const EdgeInsets.symmetric(vertical: 6),
        decoration: BoxDecoration(
          color: Colors.grey.shade100,
          borderRadius: BorderRadius.circular(8),
          border: isSelected ? Border.all(color: Colors.black, width: 1) : null,
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: isSelected ? Colors.black : Colors.grey.shade800,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: MediaQuery.of(context).viewInsets, // For keyboard safety
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: const BoxDecoration(
          borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
             Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Filter", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                Icon(Icons.close, color: Colors.black),
              ],
            ),
            const SizedBox(height: 24),

            const Text("Date", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
            const SizedBox(height: 10),
            const Text("Created Date", style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 6),

            GestureDetector(
              onTap: _pickDate,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      selectedDate == null ? "Select the date" : "${selectedDate!.day} ${_monthName(selectedDate!.month)} ${selectedDate!.year}",
                      style: TextStyle(
                        fontSize: 16,
                        color: selectedDate == null ? Colors.grey : Colors.black,
                      ),
                    ),
                    const Icon(Icons.calendar_today_outlined, size: 18),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),
            const Text("Sort by", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
            _optionButton("Recommended", sortBy, (val) => setState(() => sortBy = val)),
            _optionButton("Newest", sortBy, (val) => setState(() => sortBy = val)),
            _optionButton("Oldest", sortBy, (val) => setState(() => sortBy = val)),

            const SizedBox(height: 16),
            const Text("Status", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
            _optionButton("Paid", status, (val) => setState(() => status = val)),
            _optionButton("Pending", status, (val) => setState(() => status = val)),

            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      setState(() {
                        selectedDate = null;
                        sortBy = 'Recommended';
                        status = '';
                      });
                    },
                    child: const Text("Reset", style: TextStyle(fontSize: 16)),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context); // Or apply filter logic
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    child: const Text("Done", style: TextStyle(fontSize: 16, color: Colors.white)),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _monthName(int month) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    return months[month - 1];
  }
}
