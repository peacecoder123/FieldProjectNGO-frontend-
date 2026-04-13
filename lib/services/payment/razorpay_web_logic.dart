import 'dart:js_interop';
import 'razorpay_service.dart';
import 'razorpay_web_interop.dart';

/// Web-specific implementation for Razorpay checkout.
Future<PaymentOutcome> openRazorpayWeb({
  required int amount,
  required String key,
  required String name,
  required String description,
  required String currency,
  required String orderId,
  required String prefillName,
  required String prefillEmail,
  required String prefillPhone,
  required String themeColor,
  required void Function(PaymentOutcome) onResult,
}) async {
  // Use jsify to create the options object. This is more flexible for the JS SDK.
  final optionsData = {
    'key': key,
    'amount': amount * 100, // paise
    'name': name,
    'description': description,
    'currency': currency,
    'order_id': orderId,
    'prefill': {
      'name': prefillName,
      'email': prefillEmail,
      'contact': prefillPhone,
    },
    'theme': {
      'color': themeColor,
    },
    'handler': ((RazorpayResponse response) {
      onResult(PaymentOutcome(
        result: PaymentResult.success,
        paymentId: response.razorpay_payment_id,
        orderId: response.razorpay_order_id,
        signature: response.razorpay_signature,
      ));
    }).toJS,
    'modal': {
      'ondismiss': (() {
        onResult(const PaymentOutcome(
          result: PaymentResult.failure,
          errorMessage: 'Payment cancelled by user',
        ));
      }).toJS,
    },
  };

  final rzp = RazorpayJS(optionsData.jsify() as JSObject);
  rzp.open();
  
  return const PaymentOutcome(result: PaymentResult.failure, errorMessage: 'Handled by JS');
}
