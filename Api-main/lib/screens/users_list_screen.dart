import 'package:flutter/material.dart';
import '../models/user.dart';
import '../services/api_services.dart';
import 'user_detail_screen.dart';
import 'add_user_screen.dart';

class UsersListScreen extends StatefulWidget {
  @override
  State<UsersListScreen> createState() => _UserListScreenState();
}

class _UserListScreenState extends State<UsersListScreen> {
  final _api = ApiService();
  List<User> users = [];
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final data = await _api.getUsers();
      setState(() {
        users = data;
        _loading = false;
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Lancements SpaceX (${users.length})')),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => AddUserScreen(_api)),
          );
          _load();
        },
        child: Icon(Icons.add),
      ),
      body: _loading
          ? Center(child: CircularProgressIndicator())
          : _error != null
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.error, color: Colors.red, size: 48),
                      Text(_error!),
                      SizedBox(height: 8),
                      ElevatedButton(
                        onPressed: _load,
                        child: Text('Réessayer'),
                      ),
                    ],
                  ),
                )
              : RefreshIndicator(
                  onRefresh: _load,
                  child: ListView.builder(
                    itemCount: users.length,
                    itemBuilder: (ctx, i) {
                      final u = users[i];
                      return Card(
                        margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        child: ListTile(
                          leading: CircleAvatar(
                            child: Icon(Icons.rocket_launch, color: Colors.white),
                            backgroundColor: Colors.blue,
                          ),
                          title: Text(
                            u.name,
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          subtitle: Text(u.email),
                          trailing: Icon(Icons.chevron_right),
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => UserDetailScreen(user: u),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
    );
  }
}