class AppException implements Exception {
  final String message;
  final String? prefix;

  AppException([this.message = "Unknown Error", this.prefix]);

  @override
  String toString() {
    return "$prefix$message";
  }
}

class FetchDataException extends AppException {
  FetchDataException([String message = "Error During Communication"])
      : super(message, "Communication Error: ");
}

class BadRequestException extends AppException {
  BadRequestException([String message = "Invalid Request"])
      : super(message, "Bad Request: ");
}

class UnauthorizedException extends AppException {
  UnauthorizedException([String message = "Unauthorized Request"])
      : super(message, "Unauthorized: ");
}

class NotFoundException extends AppException {
  NotFoundException([String message = "Requested Resource Not Found"])
      : super(message, "Not Found: ");
}

class InternalServerErrorException extends AppException {
  InternalServerErrorException([String message = "Internal Server Error"])
      : super(message, "Server Error: ");
}

class NoInternetException extends AppException {
  NoInternetException([String message = "No Internet Connection"])
      : super(message, "No Internet: ");
}
