import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../core/theme/app_theme.dart';
import '../../data/services/license_service.dart';

class ActivationScreen extends StatefulWidget {
  final VoidCallback? onActivated;

  const ActivationScreen({super.key, this.onActivated});

  @override
  State<ActivationScreen> createState() => _ActivationScreenState();
}

class _ActivationScreenState extends State<ActivationScreen> {
  String _deviceCode = '...';
  final TextEditingController _tokenController = TextEditingController();
  String? _statusMessage;
  bool _isError = false;
  bool _isActivated = false;

  @override
  void initState() {
    super.initState();
    _loadDeviceCode();
    _checkActivation();
  }

  Future<void> _loadDeviceCode() async {
    final code = await LicenseService.getDeviceRequestCode();
    if (!mounted) return;
    setState(() => _deviceCode = code);
  }

  Future<void> _checkActivation() async {
    final activated = await LicenseService.isActivated();
    if (!mounted) return;
    setState(() => _isActivated = activated);
  }

  Future<void> _copyDeviceCode() async {
    await Clipboard.setData(ClipboardData(text: _deviceCode));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('تم نسخ رمز الجهاز ✅')),
    );
  }

  Future<void> _verify() async {
    final token = _tokenController.text.trim();
    if (token.isEmpty) {
      setState(() {
        _statusMessage = 'أدخل رمز التفعيل أولاً';
        _isError = true;
      });
      return;
    }

    final isValid = await LicenseService.verifyToken(token);
    if (!isValid) {
      if (!mounted) return;
      setState(() {
        _statusMessage = 'رمز التفعيل غير صحيح أو لا يطابق جهازك';
        _isError = true;
      });
      return;
    }

    await LicenseService.saveToken(token);
    if (!mounted) return;
    setState(() {
      _statusMessage = 'تم التفعيل بنجاح ✅';
      _isError = false;
      _isActivated = true;
    });
    widget.onActivated?.call();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('تفعيل التطبيق')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (_isActivated) ...[
            Card(
              color: const Color(0xFFE8F5E9),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Row(
                      children: const [
                        Icon(Icons.verified, color: AppTheme.successGreen),
                        SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'التطبيق مفعّل على جهازك ✅',
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              color: AppTheme.successGreen,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppTheme.navy,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                        onPressed: () {
                          if (widget.onActivated != null) {
                            widget.onActivated!();
                          } else {
                            Navigator.pop(context);
                          }
                        },
                        child: const Text('دخول للتطبيق'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
          ],
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'رمز جهازك (أرسله لنا عبر واتساب)',
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: AppTheme.bgLight,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Colors.black12),
                          ),
                          child: Text(
                            _deviceCode,
                            style: const TextStyle(
                              fontFamily: 'monospace',
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 2,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      IconButton(
                        icon: const Icon(Icons.copy, color: AppTheme.navy),
                        onPressed: _copyDeviceCode,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'رمز التفعيل',
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: _tokenController,
                    maxLines: 3,
                    decoration: InputDecoration(
                      hintText: 'الصق رمز التفعيل هنا',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.navy,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      onPressed: _verify,
                      child: const Text('تفعيل'),
                    ),
                  ),
                  if (_statusMessage != null) ...[
                    const SizedBox(height: 10),
                    Text(
                      _statusMessage!,
                      style: TextStyle(
                        color: _isError
                            ? AppTheme.errorRed
                            : AppTheme.successGreen,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
