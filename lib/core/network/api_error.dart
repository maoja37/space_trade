import 'dart:convert';
import 'dart:developer';

import 'package:dio/dio.dart';

class ApiError {
  final String errorMessage;

  ApiError({
    required this.errorMessage,
  });

  factory ApiError.fromDioError(Object error) {
    String errorMessage = '';


    if (error is DioException) {
      var dioError = error;
      switch (dioError.type) {
        case DioExceptionType.cancel:
          errorMessage = 'Request was cancelled';

          break;
        case DioExceptionType.connectionTimeout:
          errorMessage = 'Connection timeout';

          break;
        case DioExceptionType.connectionError:
          errorMessage = 'Oops! Check your connection';

          break;
        case DioExceptionType.receiveTimeout:
          errorMessage = 'Receive timeout in connection';

          break;
        case DioExceptionType.unknown || DioExceptionType.badResponse:
          final errorData = extractDataFromResponse(error.response);
          errorMessage = errorData['message'] ?? '';
          break;
        case DioExceptionType.sendTimeout:
          errorMessage = 'Send timeout in connection';

          break;
        case DioExceptionType.badCertificate:
          errorMessage = 'Bad certificate';
      }
    } else {
      errorMessage = _handleException(error);
    }
    log(
    'errorMessage: $errorMessage',
    );
    return ApiError(
        errorMessage: errorMessage,
       );
  }

  static String _handleException(dynamic exception) {
    if (exception is String) {
      return 'Unable to process the request, Retry!';
    } else if (exception is ApiError) {
      return exception.errorMessage;
    } else {
      return 'Unable to process the request, Retry!';
    }
  }

  static Map<String, dynamic> extractDataFromResponse(Response? response) {
    var message = '';


    var decodeResponse = response!.data;

    if (response.data != null) {
      if (decodeResponse.runtimeType == String) {
        try {
          var jsonResponse = jsonDecode(decodeResponse) as Map<String, dynamic>;
          message = jsonResponse['message'];
        } catch (e) {
          message = 'Unable to process the request, Retry!';
        }
      } else if (decodeResponse['message'] != null) {
        message = decodeResponse['message'];
      } else {
        message = 'An unexpected error occurred, please try again';
      }
    } else {
      message = response.statusMessage ?? '';
    }

    return {'message': message,};
  }

  @override
  String toString() =>
      'ApiError( errorMessage: $errorMessage)';
}
