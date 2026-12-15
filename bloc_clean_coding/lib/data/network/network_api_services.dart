import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:bloc_clean_coding/data/exceptions/app_exceptions.dart';
import 'package:bloc_clean_coding/data/network/base_api_services.dart';
import 'package:http/http.dart' as http;

class NetworkApiServices implements BaseApiServices {
  @override
  Future<dynamic> getApi(String url) async {
    dynamic jsonReponse;
    try {
      final response = await http
          .get(Uri.parse(url))
          .timeout(Duration(seconds: 50));
      jsonReponse = returnResponse(response);
    } on SocketException {
      throw NoInternetException();
    } on TimeoutException {
      throw FetchDataException('Time out error, try again');
    }
    return jsonReponse;
  }

  // delete api request
  @override
  Future<dynamic> deleteApi(String url) async {
    dynamic jsonReponse;
    try {
      final response = await http
          .delete(Uri.parse(url))
          .timeout(Duration(seconds: 50));
      jsonReponse = returnResponse(response);
    } on SocketException {
      throw NoInternetException();
    } on TimeoutException {
      throw FetchDataException('Time out error, try again');
    }
    return jsonReponse;
  }

  @override
  Future<dynamic> postApi(String url, var data) async {
    dynamic jsonReponse;
    try {
      final response = await http
          .post(Uri.parse(url), body: data)
          .timeout(Duration(seconds: 50));
      jsonReponse = returnResponse(response);
    } on SocketException {
      throw NoInternetException();
    } on TimeoutException {
      throw FetchDataException('Time out error, try again');
    }
    return jsonReponse;
  }
}

dynamic returnResponse(http.Response response) {
  switch (response) {
    case 200:
      dynamic jsonResponse = jsonDecode(response.body);
    case 400:
      dynamic jsonResponse = jsonDecode(response.body);
    case 400:
      throw FetchDataException("Error communicating with server");
  }
}
