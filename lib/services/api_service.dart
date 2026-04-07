import 'dart:convert';
import 'package:http/http.dart' as http;
import './../models/verification_result.dart';

class ApiService {
  static const String baseUrl = 'https://event-hubzz-api.onrender.com';

  static Future<VerificationResult> verifyQRCode(String qrData) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/api/user/verify'),
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'qrData': qrData,
        }),
      );

      final Map<String, dynamic> responseData = jsonDecode(response.body);
      
      return VerificationResult.fromJson(responseData);
    } catch (e) {
      return VerificationResult(
        success: false,
        message: 'Network error: ${e.toString()}',
        userDetails: null,
      );
    }
  }
}

