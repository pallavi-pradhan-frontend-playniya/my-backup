import 'package:http/http.dart' as http;
import '../constants/api_constants.dart';
import 'model/version.dart';

class VersionService {
  Future<Version?> fetchVersion() async {
    try {
      final response = await http.get(Uri.parse(ApiConstants.version));
      if (response.statusCode == 200) {
        return versionFromJson(response.body);
      }
    } catch (e) {
      print("Version fetch error: $e");
    }
    return null;
  }
}

