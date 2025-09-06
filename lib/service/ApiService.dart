import 'dart:convert';
import 'dart:developer';
import 'package:dio/dio.dart';

import '../constants/InternetCheck.dart';
import 'EndPoints.dart';

class Api_Service {
  final dio = Dio(BaseOptions(
    validateStatus: (status) {
      return status! <= 500; // Accept anything below 500
    },
  ));

  Future<Response?> getApi(String endpoint, Map<String, dynamic> headers) async {
    bool isInternetAvailable = await InternetCheck.isInternetAvailable();

    if (!isInternetAvailable) {
      log("No internet connection");
      InternetCheck.showNoInternetBottomSheet();
      return null; // Return null to signify no response due to lack of connectivity
    }

    try {
      log("Headers before request: $headers");

      Response response = await dio.get(
        '${base_url}$endpoint',
        options: Options(headers: headers),
      );

      log("API response status: ${response.statusCode}");
      // log("API response data: ${response.data}");

      if (response.statusCode == 200 || response.statusCode == 204) {
        log("Successful API call");
        return response; // Return the response for success cases
      } else {
        log("Non-200 status code received: ${response.statusCode}");
        return response; // Return the response for non-200 status codes as well
      }
    } catch (e) {
      log("Dio request error: $e");
      throw Exception("API request failed: $e");
    }
  }

  Future<Response?> getApiwithQuerryParameter(
      String endpoint,
      Map<String, dynamic> headers,
      Map<String, dynamic> querryParaMeter) async {
    bool isInternetAvailable = await InternetCheck.isInternetAvailable();

    if (isInternetAvailable) {
      try {
        Response response = await dio.get('${base_url}$endpoint',
            queryParameters: querryParaMeter,
            options: Options(
              headers: headers,
            ));
        // log("this is result: ${response.data}");
        if (response.statusCode == 200 || response.statusCode == 204) {
          print("i am here");
          return response; // Return the response if status code is 200
        } else {
          // Handle other status codes if needed
          print("Status code: ${response.statusCode}");
          return response; // Return response for other status codes as well
        }
      } catch (e) {
        print("this is error: $e");
        throw e; // Throw the error to handle it outside this function
      }
    } else {
      InternetCheck.showNoInternetBottomSheet();
      throw Exception(
          'No internet connection'); // Throw exception for no internet
    }
  }

  Future<Response?> postApi(String endpoint, Map<String, dynamic> headers,
      Map<String, dynamic> payload) async {
    try {
      bool isInternetAvailable = await InternetCheck.isInternetAvailable();
      log("this is headers: $headers");
      log("this is complete url: ${base_url}$endpoint");
      if (isInternetAvailable) {
        // try {
        var response = await dio.post(
          '${base_url}$endpoint',
          options: Options(headers: headers),
          data: payload,
        );
        // var res=jsonDecode(response.data);
        print("this is result: ${response.data}");
        log("Status code: ${response.statusCode}");
        if (response.statusCode == 200 ||
            response.statusCode == 201 ||
            response.statusCode == 204) {
          print("i am here");
          // response.
          return response; // Return the response if status code is 200
        } else {
          // Handle other status codes if needed
          print("Status code: ${response.statusCode}");
          return response; // Return response for other status codes as well
        }
        // } catch (e) {
        //   print("this is error: $e");
        //   return null;
        //   // throw e; // Throw the error to handle it outside this function
        //
        // }
      } else {
        InternetCheck.showNoInternetBottomSheet();
        throw Exception(
            'No internet connection'); // Throw exception for no internet
      }
    } catch (r) {
      log("this is error :$r");
    } finally {}
  }

  Future<Response?> deleteApi(String endpoint, Map<String, dynamic> headers,
      Map<String, dynamic> payload) async {
    bool isInternetAvailable = await InternetCheck.isInternetAvailable();

    if (isInternetAvailable) {
      try {
        Response response = await dio.delete(
          '${base_url}$endpoint',
          data: payload,
          options: Options(
            headers: headers,
          ),
        );
        // print("this is result: ${response.data}");
        if (response.statusCode == 200 || response.statusCode == 204) {
          print("i am here");
          return response; // Return the response if status code is 200
        } else {
          // Handle other status codes if needed
          print("Status code: ${response.statusCode}");
          return response; // Return response for other status codes as well
        }
      } catch (e) {
        print("this is error: $e");
        throw e; // Throw the error to handle it outside this function
      }
    } else {
      InternetCheck.showNoInternetBottomSheet();
      throw Exception(
          'No internet connection'); // Throw exception for no internet
    }
  }

  Future<Response?> putApi(
      String endpoint,
      Map<String, dynamic> headers,
      Map<String, dynamic> payload,
      Map<String, dynamic>? queryParameters) async {
    bool isInternetAvailable = await InternetCheck.isInternetAvailable();
    log("this is headers: $headers");
    log("this is complete url: ${base_url}$endpoint");
    if (isInternetAvailable) {
      // try {
      Response response = await dio.put('${base_url}$endpoint',
          data: payload, options: Options(headers: headers));
      print("this is result: ${response.data}");
      if (response.statusCode == 200 ||
          response.statusCode == 201 ||
          response.statusCode == 204) {
        print("i am here");
        // response.
        return response; // Return the response if status code is 200
      } else {
        // Handle other status codes if needed
        print("Status code: ${response.statusCode}");
        return response; // Return response for other status codes as well
      }
      // } catch (e) {
      //   print("this is error: $e");
      //   return null;
      //   // throw e; // Throw the error to handle it outside this function
      //
      // }
    } else {
      InternetCheck.showNoInternetBottomSheet();
      throw Exception(
          'No internet connection'); // Throw exception for no internet
    }
  }

  Future<Response?> patchApi(
      String endpoint,
      Map<String, dynamic> headers,
      Map<String, dynamic> payload,
      Map<String, dynamic>? queryParameters) async {
    bool isInternetAvailable = await InternetCheck.isInternetAvailable();
    log("this is headers: $headers");
    log("this is complete url: ${base_url}$endpoint");
    if (isInternetAvailable) {
      // try {
      Response response = await dio.patch('${base_url}$endpoint',
          data: payload, options: Options(headers: headers));
      print("this is result: ${response.data}");
      if (response.statusCode == 200 ||
          response.statusCode == 201 ||
          response.statusCode == 204) {
        print("i am here");
        // response.
        return response; // Return the response if status code is 200
      } else {
        // Handle other status codes if needed
        print("Status code: ${response.statusCode}");
        return response; // Return response for other status codes as well
      }
      // } catch (e) {
      //   print("this is error: $e");
      //   return null;
      //   // throw e; // Throw the error to handle it outside this function
      //
      // }
    } else {
      InternetCheck.showNoInternetBottomSheet();
      throw Exception(
          'No internet connection'); // Throw exception for no internet
    }
  }
}
