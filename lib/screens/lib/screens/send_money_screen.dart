import 'package:flutter/material.dart';

class SendMoneyScreen extends StatefulWidget {
  const SendMoneyScreen({super.key});

  @override
  State<SendMoneyScreen> createState() => _SendMoneyScreenState();
}

class _SendMoneyScreenState extends State<SendMoneyScreen> {
  static const Color _telebirrGreen = Color.fromRGBO(140, 199, 63, 1);
  static const Color _telebirrBlue = Color.fromRGBO(2, 135, 208, 1);
  static const Color _surfaceBg = Color.fromRGBO(245, 245, 245, 1);

  final _phoneController = TextEditingController();
  final _amountController = TextEditingController();
  final _remarkController = TextEditingController();

  String _selectedChannel = 'Telebirr Wallet';
  final List<double> _quickAmounts = [50, 100, 250, 500, 1000];
  Map<String, String>? _lastReceipt;
  String? _errorText;

  @override
  void dispose() {
    _phoneController.dispose();
    _amountController.dispose();
    _remarkController.dispose();
    super.dispose();
  }

  void _selectAmount(double value) {
    setState(() {
      _amountController.text = value.toStringAsFixed(0);
      _errorText = null;
    });
  }

  void _reviewDemoTransfer() {
    final phone = _phoneController.text.trim();
    final amount = double.tryParse(_amountController.text.trim());
    final remark = _remarkController.text.trim().isEmpty
        ? 'Demo transfer'
        : _remarkController.text.trim();

    if (phone.length < 9 || amount == null || amount <= 0) {
      setState(() {
        _errorText = 'Enter a valid phone number and amount in ETB.';
      });
      return;
    }

    setState(() {
      _errorText = null;
      _lastReceipt = {
        'txId': 'DEMO-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}',
        'channel': _selectedChannel,
        'recipient': phone,
        'amount': 'ETB ${amount.toStringAsFixed(2)}',
        'remark': remark,
      };
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _surfaceBg,
      appBar: AppBar(
        backgroundColor: _telebirrGreen,
        foregroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Send Money',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Balance & channel banner
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: _telebirrGreen,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Available Balance (Demo)',
                    style: TextStyle(color: Colors.white70, fontSize: 13),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'ETB 2,450.00',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      _ChannelChip(
                        label: 'Telebirr Wallet',
                        selected: _selectedChannel == 'Telebirr Wallet',
                        onTap: () =>
                            setState(() => _selectedChannel = 'Telebirr Wallet'),
                      ),
                      const SizedBox(width: 8),
                      _ChannelChip(
                        label: 'Bank / Agent (Demo)',
                        selected: _selectedChannel == 'Bank / Agent (Demo)',
                        onTap: () => setState(
                          () => _selectedChannel = 'Bank / Agent (Demo)',
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),

            // Recipient & amount card
            Card(
              color: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Recipient Details',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: _phoneController,
                      keyboardType: TextInputType.phone,
                      decoration: InputDecoration(
                        hintText: '09XX XXX XXX',
                        prefixIcon: const Icon(Icons.phone_android),
                        filled: true,
                        fillColor: _surfaceBg,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    const Text(
                      'Amount (ETB)',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: _amountController,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      decoration: InputDecoration(
                        hintText: '0.00',
                        prefixText: 'ETB ',
                        filled: true,
                        fillColor: _surfaceBg,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: _quickAmounts.map((amt) {
                        return ActionChip(
                          label: Text('${amt.toInt()}'),
                          onPressed: () => _selectAmount(amt),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 14),
                    TextField(
                      controller: _remarkController,
                      decoration: InputDecoration(
                        hintText: 'Remark (optional)',
                        prefixIcon: const Icon(Icons.notes_outlined),
                        filled: true,
                        fillColor: _surfaceBg,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                    if (_errorText != null) ...[
                      const SizedBox(height: 10),
                      Text(
                        _errorText!,
                        style: const TextStyle(
                          color: Colors.redAccent,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            SizedBox(
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: _telebirrBlue,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: _reviewDemoTransfer,
                child: const Text(
                  'Send Money',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),

            if (_lastReceipt != null) ...[
              const SizedBox(height: 16),
              Card(
                color: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                  side: const BorderSide(color: _telebirrGreen),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Demo Transfer Summary',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: _telebirrGreen,
                          fontSize: 15,
                        ),
                      ),
                      const Divider(),
                      Text('Ref: ${_lastReceipt!['txId']}'),
                      Text('Channel: ${_lastReceipt!['channel']}'),
                      Text('To: ${_lastReceipt!['recipient']}'),
                      Text('Amount: ${_lastReceipt!['amount']}'),
                      Text('Remark: ${_lastReceipt!['remark']}'),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _ChannelChip extends StatelessWidget {
  const _ChannelChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: selected ? Colors.white : Colors.white24,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: selected ? const Color.fromRGBO(140, 199, 63, 1) : Colors.white,
          ),
        ),
      ),
    );
  }
}
