import 'package:flutter/material.dart';
import 'foloosi_payment_service.dart';

/// Demo screen for Foloosi Payment Gateway.
/// ─────────────────────────────────────────────────────────────
/// Usage in any project:
///
///   Navigator.push(
///     context,
///     MaterialPageRoute(
///       builder: (_) => FoloosiPaymentScreen(
///         config: FoloosiConfig(merchantKey: 'YOUR_KEY'),
///       ),
///     ),
///   );
/// ─────────────────────────────────────────────────────────────

class FoloosiPaymentScreen extends StatefulWidget {
  final FoloosiConfig config;

  const FoloosiPaymentScreen({super.key, required this.config});

  @override
  State<FoloosiPaymentScreen> createState() => _FoloosiPaymentScreenState();
}

class _FoloosiPaymentScreenState extends State<FoloosiPaymentScreen> {
  final _amountController = TextEditingController();
  bool _loading = false;
  String? _statusMessage;
  bool? _isSuccess;

  late final FoloosiPaymentService _service;

  @override
  void initState() {
    super.initState();
    _service = FoloosiPaymentService(config: widget.config);
  }

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  Future<void> _startPayment() async {
    final amountText = _amountController.text.trim();

    if (amountText.isEmpty) {
      _showStatus('Please enter an amount', success: false);
      return;
    }

    final amount = double.tryParse(amountText);
    if (amount == null || amount <= 0) {
      _showStatus('Enter a valid amount', success: false);
      return;
    }

    setState(() {
      _loading = true;
      _statusMessage = null;
    });

    final result = await _service.pay(
      FoloosiOrderData(
        orderId: 'ORD${DateTime.now().millisecondsSinceEpoch}',
        orderDescription: 'Demo Payment',
        orderAmount: amount,
        customerName: 'Demo User',
        customerEmail: 'anurag@gmail.com',
        customerMobile: '501234567',
      ),
    );

    setState(() => _loading = false);

    if (result.success) {
      _showStatus('Payment Successful!\n${result.rawResponse}', success: true);
    } else {
      _showStatus('Payment Failed: ${result.error}', success: false);
    }
  }

  void _showStatus(String msg, {required bool success}) {
    setState(() {
      _statusMessage = msg;
      _isSuccess = success;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text(
          'Foloosi Payment',
          style: TextStyle(color: Colors.white),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 40),
            const Icon(Icons.payment, size: 64, color: Colors.blue),
            const SizedBox(height: 24),
            TextField(
              controller: _amountController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'Amount (AED)',
                hintText: 'e.g. 100.00',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.attach_money),
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: _loading ? null : _startPayment,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                ),
                child: _loading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text(
                        'Proceed to Pay',
                        style: TextStyle(fontSize: 16),
                      ),
              ),
            ),
            if (_statusMessage != null) ...[
              const SizedBox(height: 24),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: (_isSuccess ?? false)
                      ? Colors.green.shade50
                      : Colors.red.shade50,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: (_isSuccess ?? false) ? Colors.green : Colors.red,
                  ),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      (_isSuccess ?? false) ? Icons.check_circle : Icons.error,
                      color: (_isSuccess ?? false) ? Colors.green : Colors.red,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        _statusMessage!,
                        style: TextStyle(
                          color: (_isSuccess ?? false)
                              ? Colors.green.shade800
                              : Colors.red.shade800,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
