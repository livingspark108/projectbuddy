import 'package:flutter/material.dart';


class AgreementDetailScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const BackButton(color: Colors.black),
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Confidentiality (NDA)',
          style: TextStyle(color: Colors.black),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _subtitleWithBadge(),
            const SizedBox(height: 16),
            _pdfPreviewBox(),
            const SizedBox(height: 24),
            const Text(
              "Instructions:",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 8),
            const Text("1. Download the agreement PDF"),
            const Text("2. Print and sign the document."),
            const Text("3. Upload the signed copy below"),
            const SizedBox(height: 24),
            const Text(
              "Upload Signed Agreement",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 12),
            _uploadContainer(),
            const SizedBox(height: 20),
            _submitButton(isEnabled: false),
          ],
        ),
      ),
    );
  }

  Widget _subtitleWithBadge() {
    return Row(
      children: [
        const Text(
          "E-Commerce Platform",
          style: TextStyle(color: Colors.grey),
        ),
        const Spacer(),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: Colors.orange.shade100,
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Text(
            "Pending",
            style: TextStyle(
              fontSize: 12,
              color: Colors.orange,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }

  Widget _pdfPreviewBox() {
    return Container(
      width: double.infinity,
      height: 220,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Stack(
        children: [
          Align(
            alignment: Alignment.center,
            child: Image.network(
              'https://upload.wikimedia.org/wikipedia/commons/thumb/8/87/Example_of_a_Partnership_Agreement.png/800px-Example_of_a_Partnership_Agreement.png',
              height: 180,
              fit: BoxFit.contain,
            ),
          ),
          Align(
            alignment: Alignment.topRight,
            child: IconButton(
              icon: const Icon(Icons.download, size: 24),
              onPressed: () {},
            ),
          ),
        ],
      ),
    );
  }

  Widget _uploadContainer() {
    return DottedBorderBox(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: const [
          Icon(Icons.upload_rounded, size: 36, color: Colors.grey),
          SizedBox(height: 8),
          Text(
            "Upload Your signed agreement",
            style: TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }

  Widget _submitButton({required bool isEnabled}) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: isEnabled ? () {} : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: isEnabled ? Colors.blue : Colors.grey.shade300,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        child: const Text("Submit Agreement"),
      ),
    );
  }
}

class DottedBorderBox extends StatelessWidget {
  final Widget child;

  const DottedBorderBox({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 120,
      width: double.infinity,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300, style: BorderStyle.solid),
        borderRadius: BorderRadius.circular(12),
        color: Colors.grey.shade50,
      ),
      child: Center(child: child),
    );
  }
}
