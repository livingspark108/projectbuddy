import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: Invoice()));

class Invoice extends StatelessWidget {
  const Invoice({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        titleSpacing: 0,
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const BackButton(color: Colors.black),
        title:  Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("INV-2024-002",
                style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
            Text("E-Commerce Platform",
                style: TextStyle(color: Colors.grey, fontSize: 12)),
          ],
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 12.0),
            child: Chip(
              backgroundColor: Color(0xFFFFF5CC),
              label: Text(
                "Pending",
                style: TextStyle(color: Colors.orange),
              ),
              padding: EdgeInsets.symmetric(horizontal: 8),
            ),
          )
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Color(0xFF5D5FEF),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("Total Amount",
                    style: TextStyle(color: Colors.white, fontSize: 14)),
                const SizedBox(height: 8),
                const Text("₹25000",
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold)),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children:  [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Tax (18% GST)",
                            style:
                            TextStyle(color: Colors.white70, fontSize: 12)),
                        SizedBox(height: 4),
                        Text("4,500", style: TextStyle(color: Colors.white)),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Issue Date",
                            style:
                            TextStyle(color: Colors.white70, fontSize: 12)),
                        SizedBox(height: 4),
                        Text("1 Jan 2024",
                            style: TextStyle(color: Colors.white)),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Due Date",
                            style:
                            TextStyle(color: Colors.white70, fontSize: 12)),
                        SizedBox(height: 4),
                        Text("31 Jan 2024",
                            style: TextStyle(color: Colors.white)),
                      ],
                    )
                  ],
                )
              ],
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.0),
            child: Text("Bank Account Details",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
          ),
          const SizedBox(height: 16),
           Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.0),
            child:  Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Account Name",
                    style: TextStyle(color: Colors.grey, fontSize: 13)),
                SizedBox(height: 4),
                Text("Project Buddy Solutions Pvt Ltd",
                    style:
                    TextStyle(color: Colors.black87, fontWeight: FontWeight.w500)),
                SizedBox(height: 16),
                Text("Account Number",
                    style: TextStyle(color: Colors.grey, fontSize: 13)),
                SizedBox(height: 4),
                Text("1234567890123456",
                    style:
                    TextStyle(color: Colors.black87, fontWeight: FontWeight.w500)),
                SizedBox(height: 16),
                Text("IFSC Code",
                    style: TextStyle(color: Colors.grey, fontSize: 13)),
                SizedBox(height: 4),
                Text("HDFC0001234",
                    style:
                    TextStyle(color: Colors.black87, fontWeight: FontWeight.w500)),
                SizedBox(height: 16),
                Text("IFSC Code",
                    style: TextStyle(color: Colors.grey, fontSize: 13)),
                SizedBox(height: 4),
                Text("HDFC0001234",
                    style:
                    TextStyle(color: Colors.black87, fontWeight: FontWeight.w500)),
              ],
            ),
          ),
           Spacer(),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () {},
                child: const Text("Pay Now",
                    style: TextStyle(fontSize: 16, color: Colors.white)),
              ),
            ),
          )
        ],
      ),
    );
  }
}
