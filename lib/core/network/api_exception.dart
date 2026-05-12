class ApiException implements Exception {

  ApiException({
    required this.message,
    this.statusCode,
    this.data,
  });

  factory ApiException.fromResponse(int statusCode, dynamic data) {
    String message = 'An error occurred';
    
    if (data is Map<String, dynamic>) {
      message = data['message'] ?? data['error'] ?? message;
    } else if (data is String) {
      message = data;
    }

    switch (statusCode) {
      case 400:
        return BadRequestException(message: message, data: data);
      case 401:
        return UnauthorizedException(message: message, data: data);
      case 403:
        return ForbiddenException(message: message, data: data);
      case 404:
        return NotFoundException(message: message, data: data);
      case 409:
        return ConflictException(message: message, data: data);
      case 422:
        return ValidationException(message: message, data: data);
      case 429:
        return TooManyRequestsException(message: message, data: data);
      case 500:
        return ServerException(message: message, data: data);
      case 503:
        return ServiceUnavailableException(message: message, data: data);
      default:
        return ApiException(message: message, statusCode: statusCode, data: data);
    }
  }
  final String message;
  final int? statusCode;
  final dynamic data;

  @override
  String toString() => 'ApiException: $message (Status: $statusCode)';
}

class BadRequestException extends ApiException {
  BadRequestException({required String message, dynamic data})
      : super(message: message, statusCode: 400, data: data);
}

class UnauthorizedException extends ApiException {
  UnauthorizedException({required String message, dynamic data})
      : super(message: message, statusCode: 401, data: data);
}

class ForbiddenException extends ApiException {
  ForbiddenException({required String message, dynamic data})
      : super(message: message, statusCode: 403, data: data);
}

class NotFoundException extends ApiException {
  NotFoundException({required String message, dynamic data})
      : super(message: message, statusCode: 404, data: data);
}

class ConflictException extends ApiException {
  ConflictException({required String message, dynamic data})
      : super(message: message, statusCode: 409, data: data);
}

class ValidationException extends ApiException {
  ValidationException({required String message, dynamic data})
      : super(message: message, statusCode: 422, data: data);
}

class TooManyRequestsException extends ApiException {
  TooManyRequestsException({required String message, dynamic data})
      : super(message: message, statusCode: 429, data: data);
}

class ServerException extends ApiException {
  ServerException({required String message, dynamic data})
      : super(message: message, statusCode: 500, data: data);
}

class ServiceUnavailableException extends ApiException {
  ServiceUnavailableException({required String message, dynamic data})
      : super(message: message, statusCode: 503, data: data);
}

class NetworkException extends ApiException {
  NetworkException({String message = 'Network error occurred'})
      : super(message: message, statusCode: null);
}

class TimeoutException extends ApiException {
  TimeoutException({String message = 'Request timeout'})
      : super(message: message, statusCode: null);
}

class CacheException extends ApiException {
  CacheException({String message = 'Cache error occurred'})
      : super(message: message, statusCode: null);
}
