class AppException {
  final int? statusCode;
  final String message;
  final String errorCode;

  AppException({ this.statusCode, required this.message, required this.errorCode});

  @override
  String toString() {
    return message;
  }
}