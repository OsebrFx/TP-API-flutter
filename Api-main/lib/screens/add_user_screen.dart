import 'package:flutter/material.dart';
import '../models/user.dart';
import '../services/api_services.dart';

class AddUserScreen extends StatefulWidget {
  final ApiService api;
  const AddUserScreen(this.api);

  @override
  State<AddUserScreen> createState() => _AddUserScreenState();
}

class _AddUserScreenState extends State<AddUserScreen> {
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _websiteCtrl = TextEditingController();
  bool _loading = false;

  Future<void> _submit() async {
    if (_nameCtrl.text.isEmpty) return;
    setState(() => _loading = true);
    try {
      final user = User(
        id: '',
        name: _nameCtrl.text,
        email: _emailCtrl.text,
        phone: _phoneCtrl.text,
        website: _websiteCtrl.text,
      );
      await widget.api.createUser(user);
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Lancement créé !'), backgroundColor: Colors.green),
      );
    } catch (e) {
      setState(() => _loading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erreur: $e'), backgroundColor: Colors.red),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Ajouter un lancement')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _nameCtrl,
              decoration: InputDecoration(labelText: 'Nom mission', border: OutlineInputBorder()),
            ),
            SizedBox(height: 16),
            TextField(
              controller: _emailCtrl,
              decoration: InputDecoration(labelText: 'Numéro vol', border: OutlineInputBorder()),
            ),
            SizedBox(height: 16),
            TextField(
              controller: _phoneCtrl,
              decoration: InputDecoration(labelText: 'Date', border: OutlineInputBorder()),
            ),
            SizedBox(height: 16),
            TextField(
              controller: _websiteCtrl,
              decoration: InputDecoration(labelText: 'Succès', border: OutlineInputBorder()),
            ),
            SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: _loading ? null : _submit,
                style: ElevatedButton.styleFrom(minimumSize: Size(double.infinity, 50)),
                child: _loading ? CircularProgressIndicator() : Text('Créer'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
