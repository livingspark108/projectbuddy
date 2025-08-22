import 'package:flutter/material.dart';
import 'package:pjectbuddy/client/invoicedetaill.dart';

void main() => runApp(MaterialApp(home: InvoiceDetailsScreen()));

class InvoiceDetailsScreen extends StatelessWidget {
  final List<Map<String, dynamic>> invoices = [
    {
      "id": "INV-2024-002",
      "platform": "E-Commerce Platform",
      "amount": "₹29,500",
      "status": "Pending",
      "dueDate": "31 Jan 2024",
    },
    {
      "id": "INV-2024-001",
      "platform": "E-Commerce Platform",
      "amount": "₹29,500",
      "status": "Paid",
      "dueDate": "31 Jan 2024",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        titleSpacing: 0,
        leading: const BackButton(color: Colors.black),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text("Invoice & Payment", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
            SizedBox(height: 4),
            Text("Manage your Invoice and Payments", style: TextStyle(color: Colors.grey, fontSize: 13)),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [
            const SizedBox(height: 10),
            _buildSearchBar(),
            const SizedBox(height: 10),
            Expanded(
              child: ListView.builder(
                itemCount: invoices.length,
                itemBuilder: (context, index) {
                  return

                    GestureDetector(
                      onTap: () {
                    Navigator.push(context,MaterialPageRoute(builder: (context) => Invoice()));

                  },child:
                    _buildInvoiceCard(invoices[index]));
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Row(
      children: [
        Expanded(
          child: TextField(
            decoration: InputDecoration(
              hintText: "Search Invoice",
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

  Widget _buildInvoiceCard(Map<String, dynamic> invoice) {
    final bool isPaid = invoice['status'] == "Paid";
    final Color statusBg = isPaid ? Colors.blue.shade100 : Colors.orange.shade100;
    final Color statusText = isPaid ? Colors.blue : Colors.orange;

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
          // Document Icon
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: Colors.green.shade50,
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.description, color: Colors.green),
          ),
          const SizedBox(width: 12),

          // Main Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(invoice['id'], style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                const SizedBox(height: 2),
                Text(invoice['platform'], style: const TextStyle(color: Colors.grey, fontSize: 14)),
                const SizedBox(height: 10),

              ],
            ),
          ),


          // Amount and status
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                invoice['amount'],
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 6),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: statusBg,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  invoice['status'],
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: statusText,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),

        Row(

          children: [
            Expanded(
                flex:1,

                child:  Text(
                  "View Details →",
                  style: TextStyle(color: Colors.deepPurple, fontWeight: FontWeight.w500),
                )),
            Expanded(child:  Text(
              "Due: ${invoice['dueDate']}",
              style: const TextStyle(color: Colors.red, fontSize: 13),
            )),
          ],
        )
   ]) );
  }
}
