import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user.dart';

class ApiService{
  static const _base = 'https://api.spacexdata.com/v5';

  Future<List<User>> getUsers() async{
    final res = await http.get(Uri.parse('$_base/launches'));
    if(res.statusCode == 200){
      final data = jsonDecode(res.body) as List;
      return data.map((u) => User.fromJson(u)).toList();
    }
    throw Exception('Erreur ${res.statusCode}');
  }

  Future<User> getUserById(String id) async{
    final res = await http.get(Uri.parse('$_base/launches/$id'));
    if(res.statusCode == 200){
      return User.fromJson(jsonDecode(res.body));
    }
    throw Exception('Lancement non trouvé');
  }

  Future<User> createUser(User user) async{
    throw Exception('Création non supportée par SpaceX API');
  }
}