import 'package:flutter/material.dart';

class SettingsBottomSheet extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.9,
      builder: (context, scrollController) => Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          controller: scrollController,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Settings",
                      style: TextStyle(
                          fontSize: 18, fontWeight: FontWeight.bold)),
                  IconButton(
                    icon: Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  )
                ],
              ),
              SizedBox(height: 16),

              // User Info
              Row(
                children: [
                  CircleAvatar(
                    radius: 26,
                    backgroundImage: NetworkImage(
                      'https://randomuser.me/api/portraits/men/32.jpg',
                    ), // Replace with your asset if needed
                  ),
                  SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Rohit Sharma",
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 16)),
                      SizedBox(height: 4),
                      Text("Web Designer • EMP001",
                          style:
                          TextStyle(color: Colors.grey.shade600, fontSize: 13)),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 24),

              // General Section
              Text("General", style: TextStyle(fontWeight: FontWeight.w500)),
              SizedBox(height: 12),
              _buildSettingTile(
                  icon: Icons.notifications_none,
                  title: "Notification Settings",
                  onTap: () {}),
              _buildSettingTile(
                  icon: Icons.sync,
                  title: "Change password",
                  onTap: () {}),
              SizedBox(height: 24),

              // Legals Section
              Text("Legals", style: TextStyle(fontWeight: FontWeight.w500)),
              SizedBox(height: 12),
              _buildSettingTile(
                  icon: Icons.description_outlined,
                  title: "Terms of Services",
                  onTap: () {}),
              _buildSettingTile(
                  icon: Icons.privacy_tip_outlined,
                  title: "Privacy Policy",
                  onTap: () {}),
              SizedBox(height: 40),

              // Logout Button
              SizedBox(
                width: double.infinity,
                child: TextButton.icon(
                  onPressed: () {
                    // Logout logic
                    Navigator.pop(context);
                  },
                  icon: Icon(Icons.logout, color: Colors.red),
                  label: Text("Logout",
                      style: TextStyle(
                          color: Colors.red, fontWeight: FontWeight.w500)),
                  style: TextButton.styleFrom(
                    backgroundColor: Colors.red.shade50,
                    padding: EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSettingTile({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(bottom: 8),
        padding: EdgeInsets.symmetric(vertical: 16, horizontal: 12),
        decoration: BoxDecoration(
          color: Colors.grey.shade100,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Icon(icon, size: 20, color: Colors.black87),
            SizedBox(width: 12),
            Text(title, style: TextStyle(fontSize: 15)),
          ],
        ),
      ),
    );
  }
}
