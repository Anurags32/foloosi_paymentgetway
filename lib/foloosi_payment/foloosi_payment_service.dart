import 'dart:convert';
import 'package:foloosi_plugins/foloosi_plugins.dart';

/// Foloosi Payment Service
/// ─────────────────────────────────────────────────────────────
/// Portable file — copy the entire `foloosi_payment/` folder to
/// any Flutter project and it works out of the box.
///
/// Setup:
///   1. Add `foloosi_plugins: ^1.0.16` to pubspec.yaml
///   2. Replace [merchantKey] with your real key from foloosi.com
/// ─────────────────────────────────────────────────────────────

class FoloosiConfig {
  final String merchantKey;
  final String customColor;

  const FoloosiConfig({
    required this.merchantKey,
    this.customColor = '#1E8449',
  });
}

class FoloosiOrderData {
  final String orderId;
  final String orderDescription;
  final double orderAmount;
  final String currencyCode;
  final String country;
  final String customerName;
  final String customerEmail;
  final String customerMobile;

  const FoloosiOrderData({
    required this.orderId,
    required this.orderDescription,
    required this.orderAmount,
    this.currencyCode = 'AED',
    this.country = 'ARE',
    required this.customerName,
    required this.customerEmail,
    required this.customerMobile,
  });

  Map<String, dynamic> toMap() => {
        'orderId': orderId,
        'orderDescription': orderDescription,
        'orderAmount': orderAmount,
        'currencyCode': currencyCode,
        'country': country,
        'state': '',
        'postalCode': '',
        'customerUniqueReference': '',
        'customer': {
          'name': customerName,
          'email': customerEmail,
          'mobile': customerMobile,
          'code': '',
          'address': '',
          'city': '',
        },
      };
}

class FoloosiPaymentResult {
  final bool success;
  final String? rawResponse;
  final String? error;

  const FoloosiPaymentResult._({
    required this.success,
    this.rawResponse,
    this.error,
  });

  factory FoloosiPaymentResult.success(String raw) =>
      FoloosiPaymentResult._(success: true, rawResponse: raw);

  factory FoloosiPaymentResult.failure(String err) =>
      FoloosiPaymentResult._(success: false, error: err);
}

class FoloosiPaymentService {
  final FoloosiConfig config;

  FoloosiPaymentService({required this.config});

  /// Call this to launch the Foloosi payment sheet.
  Future<FoloosiPaymentResult> pay(FoloosiOrderData order) async {
    try {
      // 1. Initialise SDK with merchant key
      await FoloosiPlugins.init(json.encode({
        'merchantKey': config.merchantKey,
        'customColor': config.customColor,
      }));

      FoloosiPlugins.setLogVisible(true);

      // 2. Trigger payment
      final result = await FoloosiPlugins.makePayment(
        json.encode(order.toMap()),
      );

      return FoloosiPaymentResult.success(result.toString());
    } on Exception catch (e) {
      return FoloosiPaymentResult.failure(e.toString());
    }
  }
}
