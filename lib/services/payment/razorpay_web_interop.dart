@JS()
library;

import 'dart:js_interop';

/// Helper to call the Razorpay Web SDK directly via JS Interop.
/// This bypasses the MethodChannel limitation of the razorpay_flutter package.
@JS('Razorpay')
extension type RazorpayJS._(JSObject _) implements JSObject {
  external RazorpayJS(JSObject options);
  external void open();
}

/// JS mapping for the success response returned by Razorpay.
@JS()
@anonymous
extension type RazorpayResponse(JSObject _) implements JSObject {
  external String? get razorpay_payment_id;
  external String? get razorpay_order_id;
  external String? get razorpay_signature;
}
