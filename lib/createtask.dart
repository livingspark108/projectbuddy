import 'package:flutter/material.dart';

class TaskCreateBottomSheet extends StatefulWidget {
  @override
  _TaskCreateBottomSheetState createState() => _TaskCreateBottomSheetState();
}

  class _TaskCreateBottomSheetState extends State<TaskCreateBottomSheet> {
  String? selectedPriority;
  String? selectedMember;
  DateTime? selectedDate;
  TextEditingController taskNameController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();

  List<Map<String, String>> attachments = [
    {"name": "Payment flow diagram.pdf", "size": "2.4 MB"},
    {"name": "API Documentation.pdf", "size": "1.8 MB"},
  ];

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.95,
      builder: (_, controller) => Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          controller: controller,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Text("In Project 1",
                          style: TextStyle(fontWeight: FontWeight.w500)),
                      Icon(Icons.keyboard_arrow_down),
                    ],
                  ),
                  IconButton(
                    icon: Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  )
                ],
              ),
              SizedBox(height: 12),
              _buildLabel("Task Name"),
              _buildTextField("Enter your task name", controller: taskNameController),
              SizedBox(height: 16),
              _buildLabel("Priority"),
              _buildDropdown(
                hint: "Select priority",
                value: selectedPriority,
                items: ["High", "Medium", "Low"],
                onChanged: (val) => setState(() => selectedPriority = val),
              ),
              SizedBox(height: 16),
              _buildLabel("Member"),
              _buildDropdown(
                hint: "Select team members",
                value: selectedMember,
                items: ["John", "Jane", "Alex", "Alice"],
                onChanged: (val) => setState(() => selectedMember = val),
              ),
              SizedBox(height: 16),
              _buildLabel("Due Date"),
              GestureDetector(
                onTap: () async {
                  DateTime? date = await showDatePicker(
                    context: context,
                    initialDate: selectedDate ?? DateTime.now(),
                    firstDate: DateTime(2020),
                    lastDate: DateTime(2100),
                  );
                  if (date != null) setState(() => selectedDate = date);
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
                      Text(
                        selectedDate == null
                            ? "Select the Deadline"
                            : "${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}",
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                      Icon(Icons.calendar_today),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 16),
              _buildLabel("Description"),
              _buildTextField("Write here", controller: descriptionController, maxLines: 4),
              SizedBox(height: 16),
              Text("Attachments", style: TextStyle(fontWeight: FontWeight.w500)),
              SizedBox(height: 12),
              ...attachments.map((file) => _buildFileTile(file)),
              SizedBox(height: 24),
              Row(
                children: [
                  IconButton(
                    icon: Icon(Icons.attach_file),
                    onPressed: () {
                      // Add attachment logic
                    },
                  ),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        // Submit logic
                        Navigator.pop(context);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black,
                        padding: EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                      child: Text("Create Task",
                          style: TextStyle(fontWeight: FontWeight.bold)),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Text(text, style: TextStyle(fontWeight: FontWeight.w500));
  }

  Widget _buildTextField(String hint,
      {TextEditingController? controller, int maxLines = 1}) {
    return Container(
      margin: EdgeInsets.only(top: 4),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(12),
      ),
      child: TextField(
        controller: controller,
        maxLines: maxLines,
        decoration: InputDecoration(
          contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
          hintText: hint,
          border: InputBorder.none,
        ),
      ),
    );
  }

  Widget _buildDropdown({
    required String hint,
    required String? value,
    required List<String> items,
    required Function(String?) onChanged,
  }) {
    return Container(
      margin: EdgeInsets.only(top: 4),
      padding: EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(12),
      ),
      child: DropdownButton<String>(
        value: value,
        hint: Text(hint, style: TextStyle(fontWeight: FontWeight.w600)),
        isExpanded: true,
        underline: SizedBox(),
        onChanged: onChanged,
        items: items.map((item) {
          return DropdownMenuItem<String>(
            value: item,
            child: Text(item),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildFileTile(Map<String, String> file) {
    return Container(
      margin: EdgeInsets.only(bottom: 8),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: Colors.purple.shade100,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(Icons.insert_drive_file, size: 20, color: Colors.purple),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(file['name']!, style: TextStyle(fontWeight: FontWeight.w600)),
                SizedBox(height: 2),
                Text(file['size']!, style: TextStyle(fontSize: 12, color: Colors.grey)),
              ],
            ),
          ),
          IconButton(
            icon: Icon(Icons.close),
            onPressed: () {
              setState(() {
                attachments.remove(file);
              });
            },
          ),
        ],
      ),
    );
  }
}
