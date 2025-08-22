import 'package:flutter/material.dart';
import 'package:pjectbuddy/client/agreement.dart';
import 'package:pjectbuddy/client/dashboardcontent.dart';
import 'package:pjectbuddy/client/project.dart';
import 'package:pjectbuddy/client/projectmain.dart';
import 'package:pjectbuddy/client/ticket.dart';

import 'invoice.dart';




class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _currentIndex = 0;

    List<Widget> _pages = [
    DashboardContent(), // Home
    ProjectListScreen(),
    AgreementsScreen(),
    InvoiceScreen(),
    TicketScreen(),
  ];

  final _titles = ["Home", "Projects", "Agreement", "Invoices", "Tickets"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      backgroundColor: Colors.grey.shade100,
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (i) => setState(() => _currentIndex = i),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.folder), label: "Projects"),
          BottomNavigationBarItem(icon: Icon(Icons.article), label: "Agreement"),
          BottomNavigationBarItem(icon: Icon(Icons.receipt_long), label: "Invoices"),
          BottomNavigationBarItem(icon: Icon(Icons.confirmation_number), label: "Tickets"),
        ],
      ),
    );
  }
}
