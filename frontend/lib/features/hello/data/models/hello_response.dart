class HelloResponse {
  final bool success;
  final String message;
  final String timestamp;

  const HelloResponse({
    required this.success,
    required this.message,
    required this.timestamp,
  });

  factory HelloResponse.fromJson(Map<String, dynamic> json) {
    return HelloResponse(
      success: json['success'] as bool,
      message: json['message'] as String,
      timestamp: json['timestamp'] as String,
    );
  }
}
