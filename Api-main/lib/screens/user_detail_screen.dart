import 'package:flutter/material.dart';
import '../models/user.dart';

class UserDetailScreen extends StatelessWidget {
  final User user;
  const UserDetailScreen({required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(user.name)),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: CircleAvatar(
                radius: 50,
                child: Text(user.name[0], style: TextStyle(fontSize: 40, color: Colors.white)),
                backgroundColor: Colors.blue,
              ),
            ),
            SizedBox(height: 24),
            _infoTile(Icons.rocket_launch, 'Mission', user.name),
            _infoTile(Icons.numbers, 'Vol numéro', user.email),
            _infoTile(Icons.calendar_today, 'Date', user.phone),
            _infoTile(Icons.check_circle, 'Succès', user.website),
          ],
        ),
      ),
    );
  }

  Widget _infoTile(IconData icon, String label, String value) {
    return Card(
      margin: EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Icon(icon, color: Colors.blue),
        title: Text(label, style: TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(value),
      ),
    );
  }
}
