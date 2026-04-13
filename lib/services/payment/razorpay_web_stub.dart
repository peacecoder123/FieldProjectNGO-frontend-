import 'razorpay_service.dart';

/// Stub for non-web platforms to avoid compilation errors.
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
  throw UnsupportedError('Razorpay Web is not supported on this platform.');
}
