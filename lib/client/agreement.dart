import 'package:flutter/material.dart';
import 'package:pjectbuddy/client/agreementdetail.dart';

void main() => runApp(MaterialApp(home: AgreementsScreen()));

class AgreementsScreen extends StatefulWidget {
  @override
  _AgreementsScreenState createState() => _AgreementsScreenState();
}

class _AgreementsScreenState extends State<AgreementsScreen> {
  int selectedTab = 0; // 0 = Pending, 1 = Signed

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Agreements', style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const BackButton(color: Colors.black),
      ),
      body: Column(
        children: [
          const SizedBox(height: 10),
          _buildSegmentedTab(),
          const SizedBox(height: 16),
          if (selectedTab == 0) _buildAgreementContainer("Confidentiality (NDA)", "E-Commerce Platform", "Pending"),
          if (selectedTab == 1) ...[
            _buildAgreementContainer("Service Agreement", "Logistics App", "Signed"),
            _buildAgreementContainer("Partnership Terms", "Marketplace", "Signed"),
          ],
        ],
      ),
    );
  }

  Widget _buildSegmentedTab() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        height: 40,
        decoration: BoxDecoration(
          color: Colors.grey.shade200,
          borderRadius: BorderRadius.circular(25),
        ),
        child: Row(
          children: [
            _buildTabButton("Pending", 0, 1),
            _buildTabButton("Signed", 1, 2),
          ],
        ),
      ),
    );
  }

  Widget _buildTabButton(String label, int index, int count) {
    final isSelected = selectedTab == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => selectedTab = index),
        child: Container(
          decoration: BoxDecoration(
            color: isSelected ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(25),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(label, style: TextStyle(fontWeight: FontWeight.w600, color: Colors.black)),
                const SizedBox(width: 6),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: isSelected ? Colors.grey.shade300 : Colors.transparent,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    count.toString(),
                    style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAgreementContainer(String title, String subtitle, String status) {
    final isPending = status.toLowerCase() == 'pending';
    final isSigned = status.toLowerCase() == 'signed';

    Color badgeColor = Colors.grey.shade200;
    Color textColor = Colors.black;

    if (isPending) {
      badgeColor = Colors.orange.shade100;
      textColor = Colors.orange;
    } else if (isSigned) {
      badgeColor = Colors.blue.shade100;
      textColor = Colors.blue;
    }

    return
      GestureDetector(
        onTap: () async {

      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => AgreementDetailScreen()),
      );
    },child:

      Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(12),
          color: Colors.white,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(Icons.insert_drive_file_outlined, color: Colors.deepPurple),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
                  const SizedBox(height: 4),
                  Text(subtitle, style: const TextStyle(color: Colors.grey)),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: badgeColor,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      status,
                      style: TextStyle(
                        fontSize: 12,
                        color: textColor,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.open_in_new, color: Colors.grey),
          ],
        ),
      ),
    ));
  }

  Widget _buildAgreementContainer1({
    required String title,
    required String subtitle,
    required String status,
  }) {
    final isSigned = status.toLowerCase() == 'signed';

    return

      GestureDetector(
        onTap: () async {

      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => AgreementDetailScreen()),
      );
    },child:
      Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.insert_drive_file_outlined, color: Colors.deepPurple),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
                const SizedBox(height: 4),
                Text(subtitle, style: const TextStyle(color: Colors.grey)),
                const SizedBox(height: 8),
                if (isSigned)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.blue.shade100,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      "Signed",
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.blue,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const Icon(Icons.open_in_new, color: Colors.grey),
        ],
      ),
    ));
  }
}

