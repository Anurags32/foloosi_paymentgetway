# Foloosi Payment Gateway — Flutter Demo

A clean, portable Flutter integration for the **Foloosi Payment Gateway** using [`foloosi_plugins ^1.0.16`](https://pub.dev/packages/foloosi_plugins).

---

## 📁 Project Structure

```
lib/
├── main.dart                              # Demo entry point
└── foloosi_payment/
    ├── foloosi_payment_service.dart       # Core SDK logic (portable)
    └── foloosi_payment_screen.dart        # Ready-made payment UI (portable)
```

> The `foloosi_payment/` folder is fully self-contained.  
> Just copy it into any Flutter project and you're good to go.

---

## 🚀 Quick Start

### 1. Add dependency

```yaml
dependencies:
  foloosi_plugins: ^1.0.16
```

```bash
flutter pub get
```

### 2. Copy the folder

Copy `lib/foloosi_payment/` into your project's `lib/` directory.

### 3. Navigate to the payment screen

```dart
import 'package:your_app/foloosi_payment/foloosi_payment_screen.dart';
import 'package:your_app/foloosi_payment/foloosi_payment_service.dart';

Navigator.push(
  context,
  MaterialPageRoute(
    builder: (_) => FoloosiPaymentScreen(
      config: FoloosiConfig(
        merchantKey: 'YOUR_MERCHANT_KEY',
        customColor: '#1E8449', // optional
      ),
    ),
  ),
);
```

---

## 🔑 Getting Your Merchant Key

1. Sign up at [foloosi.com](https://www.foloosi.com)
2. Go to your dashboard → API Keys
3. Copy your **Merchant Key** and replace `'YOUR_MERCHANT_KEY'`

---

## 🧩 API Reference

### `FoloosiConfig`

| Parameter | Type | Required | Description |
|---|---|---|---|
| `merchantKey` | `String` | ✅ | Your Foloosi merchant key |
| `customColor` | `String` | ❌ | Hex color for SDK UI (default: `#1E8449`) |

### `FoloosiOrderData`

| Parameter | Type | Required | Description |
|---|---|---|---|
| `orderId` | `String` | ✅ | Unique order ID |
| `orderDescription` | `String` | ✅ | Description shown to customer |
| `orderAmount` | `double` | ✅ | Payment amount |
| `currencyCode` | `String` | ❌ | Default: `AED` |
| `country` | `String` | ❌ | Default: `ARE` |
| `customerName` | `String` | ✅ | Customer full name |
| `customerEmail` | `String` | ✅ | Valid customer email |
| `customerMobile` | `String` | ✅ | Customer mobile number |

### `FoloosiPaymentResult`

```dart
result.success       // bool
result.rawResponse   // String? — SDK response on success
result.error         // String? — error message on failure
```

---

## 💡 Using the Service Directly (without the screen)

```dart
final service = FoloosiPaymentService(
  config: FoloosiConfig(merchantKey: 'YOUR_MERCHANT_KEY'),
);

final result = await service.pay(
  FoloosiOrderData(
    orderId: 'ORD001',
    orderDescription: 'Order #001',
    orderAmount: 150.0,
    customerName: 'John Doe',
    customerEmail: '[email protected]',
    customerMobile: '501234567',
  ),
);

if (result.success) {
  print('Payment done: ${result.rawResponse}');
} else {
  print('Failed: ${result.error}');
}
```

---

## ⚠️ Notes

- Merchant key mein `$` sign ho toh Dart raw string use karo:
  ```dart
  merchantKey: r'test_$2y$10$your_key_here'
  ```
- Foloosi SDK real/valid email validate karta hai — fake emails reject ho jaati hain.
- Test mode ke liye Foloosi dashboard se **test merchant key** use karo.

---

## 📦 Dependencies

| Package | Version |
|---|---|
| `foloosi_plugins` | `^1.0.16` |
| `flutter` | SDK |

---

## 📄 License

This demo project is for integration reference only.  
Foloosi SDK © [Foloosi Technologies Pvt Ltd](https://www.foloosi.com)
