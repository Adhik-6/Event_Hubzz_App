class VerificationResult {
  final bool success;
  final String message;
  final UserDetails? userDetails;

  VerificationResult({
    required this.success,
    required this.message,
    this.userDetails,
  });

  factory VerificationResult.fromJson(Map<String, dynamic> json) {
    return VerificationResult(
      success: json['success'] ?? false,
      message: json['message'] ?? 'Unknown response',
      userDetails: json.containsKey('userDetails') && json['userDetails'] != null
          ? UserDetails.fromJson(json['userDetails'])
          : null,
    );
  }
}

class UserDetails {
  final String eventTitle;
  final String fullName;
  final String mail;

  UserDetails({
    required this.eventTitle,
    required this.fullName,
    required this.mail,
  });

  factory UserDetails.fromJson(Map<String, dynamic> json) {
    return UserDetails(
      eventTitle: json['eventId']?['title'] ?? '',
      fullName: json['userId']?['fullName'] ?? '',
      mail: json['mail'] ?? '',
    );
  }
}

