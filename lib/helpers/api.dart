import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:wisatpong/helpers/user_info.dart';
import 'app_exception.dart';

class Api {
  Future<dynamic> post(dynamic url, dynamic data) async {
    var token = await UserInfo().getToken();
    var responseJson;

    try {
      String urlStr = url.toString();
      urlStr = urlStr.replaceAll(RegExp(r'(?<!:)//+'), '/');
      final uri = Uri.parse(urlStr);
      print('POST to: ' + uri.toString());
      print('Request body: ' + json.encode(data));
      if (token == null || token!.isEmpty) {
        print('No auth token present');
      } else {
        print('Auth token length: ' + token!.length.toString());
      }

      final headers = <String, String>{
        "Content-Type": "application/json",
      };
      if (token != null && token!.isNotEmpty) {
        headers[HttpHeaders.authorizationHeader] = "Bearer $token";
      }
      print('Request headers: ' + headers.toString());

      print('URI host: ${uri.host}, port: ${uri.hasPort ? uri.port : '(default)'}');

      final response = await http.post(
        uri,
        body: json.encode(data),
        headers: headers,
      );

      print('Response status: ' + response.statusCode.toString());
      print('Response body: ' + response.body);
      responseJson = _returnResponse(response);
    } on SocketException {
      throw FetchDataException('No Internet connection');
    } catch (e, st) {
      print('Api.post unexpected error: $e');
      print(st);
      rethrow;
    }

    return responseJson;
  }

  Future<dynamic> get(dynamic url) async {
    var token = await UserInfo().getToken();
    var responseJson;

    try {
      final getHeaders = <String, String>{};
      if (token != null && token!.isNotEmpty) {
        getHeaders[HttpHeaders.authorizationHeader] = "Bearer $token";
      }
      final response = await http.get(
        Uri.parse(url),
        headers: getHeaders.isEmpty ? null : getHeaders,
      );
      responseJson = _returnResponse(response);
    } on SocketException {
      throw FetchDataException('No Internet connection');
    }

    return responseJson;
  }

  Future<dynamic> delete(dynamic url) async {
    var token = await UserInfo().getToken();
    var responseJson;

    try {
      final deleteHeaders = <String, String>{};
      if (token != null && token!.isNotEmpty) {
        deleteHeaders[HttpHeaders.authorizationHeader] = "Bearer $token";
      }
      final response = await http.delete(
        Uri.parse(url),
        headers: deleteHeaders.isEmpty ? null : deleteHeaders,
      );
      responseJson = _returnResponse(response);
    } on SocketException {
      throw FetchDataException('No Internet connection');
    }

    return responseJson;
  }

  Future<dynamic> put(dynamic url, dynamic data) async {
    var token = await UserInfo().getToken();
    var responseJson;

    try {
      String urlStr = url.toString();
      urlStr = urlStr.replaceAll(RegExp(r'(?<!:)//+'), '/');
      final uri = Uri.parse(urlStr);
      print('PUT to: ' + uri.toString());
      print('Request body: ' + json.encode(data));

      final headers = <String, String>{
        "Content-Type": "application/json",
      };
      if (token != null && token!.isNotEmpty) {
        headers[HttpHeaders.authorizationHeader] = "Bearer $token";
      }
      print('Request headers: ' + headers.toString());
      print('URI host: [0m${uri.host}, port: ${uri.hasPort ? uri.port : '(default)'}');

      final response = await http.put(
        uri,
        body: json.encode(data),
        headers: headers,
      );

      print('Response status: ' + response.statusCode.toString());
      print('Response body: ' + response.body);
      responseJson = _returnResponse(response);
    } on SocketException {
      throw FetchDataException('No Internet connection');
    } catch (e, st) {
      print('Api.put unexpected error: $e');
      print(st);
      rethrow;
    }

    return responseJson;
  }

  dynamic _returnResponse(http.Response response) {
    switch (response.statusCode) {
      case 200:
      case 201:
        return response;
      case 400:
        throw BadRequestException(response.body.toString());
      case 401:
      case 403:
        throw UnauthorisedException(response.body.toString());
      case 422:
        throw InvalidInputException(response.body.toString());
      case 500:
      default:
        throw FetchDataException(
          'Error occured while communication with server. Status code: ${response.statusCode}',
        );
    }
  }
}
