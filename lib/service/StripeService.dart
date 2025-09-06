import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:flickclub/constants/CustomSnackBar.dart';
import 'package:flickclub/controller/nfcController.dart';
import 'package:flickclub/service/ApiService.dart';
import 'package:flickclub/service/EndPoints.dart';
import 'package:flickclub/utils/localStorage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:get/get.dart';

class StripeService {
  StripeService._();

  static final StripeService instance = StripeService._();
  NfcController _controller = Get.find<NfcController>();
  String? methodId;
  String? payAmount;

  Future<void> makePayment({required int amount, required String shopId}) async {
    try {
      log("Payment intent ID: ${_controller.paymentInentId.value}");
      payAmount=amount.toString();
      methodId=shopId;
      final paymentIntentClientSecret = await _createPaymentIntent(amount, "GBP");
      if (paymentIntentClientSecret == null) return;

      await _initPaymentSheet(paymentIntentClientSecret);
      await _processPayment();
    } catch (e) {
      _handleError(e);
    }
  }

  Future<String?> _createPaymentIntent(int amount, String currency) async {
    try {
      final Dio dio = Dio();
      final response = await dio.post(
        "https://api.stripe.com/v1/payment_intents",
        data: {
          "amount": _calculateAmount(amount),
          "currency": currency,
        },
        options: Options(
          contentType: Headers.formUrlEncodedContentType,
          headers: {
            "Authorization": "Bearer $Stripe_SECRETKey",
            "Content-Type": 'application/x-www-form-urlencoded',
          },
        ),
      );
      log("Response from Stripe: ${response.data}");

      // methodId = response.data["id"];
      return response.data?["client_secret"];
    } catch (e) {
      _handleError(e);
      return null;
    }
  }

  Future<void> _initPaymentSheet(String clientSecret) async {
    log("Initializing payment sheet...");
    await Stripe.instance.initPaymentSheet(
      paymentSheetParameters: SetupPaymentSheetParameters(
        paymentIntentClientSecret: clientSecret,
        merchantDisplayName: "Hussain Mustafa",
        appearance: PaymentSheetAppearance(
          colors: PaymentSheetAppearanceColors(
            primaryText: Colors.black,
            secondaryText: Colors.black,
            background: Colors.white,
            componentBackground: Colors.white,
            componentText: Colors.grey,
            placeholderText: Colors.black,
          ),
        ),
      ),
    );
  }

  Future<void> _processPayment() async {
    try {
      log("Processing payment...");
      final paymentResult = await Stripe.instance.presentPaymentSheet().whenComplete(() async {
        log("this is payment intent id: $methodId");
       await paymentIntentApi();
      });
      await Stripe.instance.confirmPaymentSheetPayment().whenComplete((){


      });
      log("Payment Result: $paymentResult");

      // If the payment was successful, retrieve the payment method ID
      if (paymentResult != null) {
        // Note: The paymentResult object might not directly contain the payment method ID.
        // You may need to confirm the payment intent to get more details.

      }
    } catch (e) {
      _handleError(e);
    }
  }

  Future<Map<String, dynamic>> _retrievePaymentIntent(String paymentIntentId) async {
    try {
      final Dio dio = Dio(BaseOptions(
        validateStatus: (status) {
          return status! <= 500; // Accept anything below 500
        },
      ));
      final response = await dio.get(
        "https://api.stripe.com/v1/payment_intents/$paymentIntentId",
        options: Options(
          headers: {
            "Authorization": "Bearer $Stripe_SECRETKey",
          },
        ),
      );
      return response.data;
    } catch (e) {
      _handleError(e);
      return {};
    }
  }


  Future paymentIntentApi() async {
    try {
      _controller.loader.value = true;
      dynamic token = await LocalStorage().getData("token");
      Map<String, dynamic> payload = {
        "amount":payAmount.toString(),
        "currency":"GBP",
        "shopId":methodId.toString(),
        "status":"succeeded"
      };
      log("this is payload: $payload");
      var response = await Api_Service().postApi(
          confrimPayment_Api, {"Authorization": "Bearer $token"}, payload);
      log("thsi is response: ${response?.data}");

      if (response != null || response?.statusCode == 200||response?.statusCode == 201) {
        _controller.loader.value = false;
        // paymentInentId.value = response.data["paymentIntentId"].toString();

      } else {
        _controller.loader.value = false;
        CustomSnackBar()
            .apiSnackBar("Error", "Something went wrong", SnackPosition.BOTTOM);
      }
      // emailController.value.clear();
      // pass.value.clear();
    } catch (e) {
      _controller.loader.value = false;
      log("this is error: $e");
    } finally {
      _controller.loader.value = false;
    }
  }
  String _calculateAmount(int amount) {
    return (amount * 100).toString(); // Convert amount to smallest currency unit (e.g., cents)
  }

  void _handleError(dynamic error) {
    log("Error occurred: $error");
    // Implement additional error handling logic if necessary
  }
}
