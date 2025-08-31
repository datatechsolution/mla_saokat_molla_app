import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:sarasari_saokat/constants/urls.dart';
import '../models/dropdown_models.dart';
import '../models/member_model.dart';

class ApiService {
  static const baseUrl = Appurls.host+'/api/report/';

  static Future<List<DropdownItem>> getDropdownList(String endpoint) async {
    final response = await http.get(Uri.parse('$baseUrl$endpoint/'));
    if (response.statusCode == 200) {
      final List data = json.decode(response.body);
      return data.map((e) => DropdownItem.fromJson(e)).toList();
    } else {
      return [];
    }
  }

  static Future<List<CommitteeMember>> getCommitteeMembers(String query) async {
    final response = await http.get(Uri.parse('$baseUrl$query'));
    if (response.statusCode == 200) {
      final List data = json.decode(response.body);
      return data.map((e) => CommitteeMember.fromJson(e)).toList();
    } else {
      return [];
    }
  }
}
