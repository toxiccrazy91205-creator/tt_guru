import 'package:http/http.dart' as http;
import 'dart:convert';

void main() async {
  final url = Uri.parse('https://thetarotguru.com/tarotapi/specialfeatures/specialprediction.php');
  try {
    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: json.encode({
        'type': "osho",
        'userId': 1,
        'name': "Test",
        'dateOfBirth': DateTime.now().toIso8601String(),
        'birthTime': "10:00",
        'randomNumbers': [1, 2, 3, 4],
      }),
    );
    print('Headers: ${response.headers}');
    print('Status: ${response.statusCode}');
    print('Body: ${response.body}');
  } catch (e) {
    print('Error: $e');
  }
}
