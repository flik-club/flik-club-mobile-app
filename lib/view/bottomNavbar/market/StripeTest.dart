import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';

class PaymentScreen extends StatelessWidget {
  final _cardFieldKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Payment')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Container( decoration: BoxDecoration(
              border: Border.all(color: Colors.grey, width: 1.5), // Set border color and width
              borderRadius: BorderRadius.circular(8), // Optional: rounded corners
            ),
              child: CardField(
                key: _cardFieldKey,

                decoration: InputDecoration(floatingLabelAlignment:FloatingLabelAlignment.center,
                floatingLabelBehavior:FloatingLabelBehavior.always  , border: InputBorder.none,   ),
                dangerouslyGetFullCardDetails: true,
                onCardChanged: (card) {
                  // Handle card input changes
                },
              ),
            ),
            ElevatedButton(
              onPressed: _createPaymentMethod,
              child: Text('Pay'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _createPaymentMethod() async {
    try {
      // Create a PaymentMethod
      final paymentMethod = await Stripe.instance.createPaymentMethod(
       params:  PaymentMethodParams.card(
          // You can use `CardField` to collect card info, or manually pass the details.
          paymentMethodData: PaymentMethodData(

          ),
        ),
      );

      print('Payment Method ID: ${paymentMethod}');
      // You can now use the paymentMethod.id to proceed with the payment.
    } catch (e) {
      print('Error creating PaymentMethod: $e');
    }
  }
}
