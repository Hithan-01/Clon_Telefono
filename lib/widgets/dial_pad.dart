import 'package:flutter/material.dart';
import 'dial_button.dart';

class DialPad extends StatefulWidget {
  const DialPad({super.key});

  @override
  State<DialPad> createState() => _DialPadState();
}

class _DialPadState extends State<DialPad> {
  String _dialedNumber = '';

  void _addDigit(String digit) {
    setState(() {
      _dialedNumber += digit;
    });
  }

  void _removeDigit() {
    if (_dialedNumber.isNotEmpty) {
      setState(() {
        _dialedNumber = _dialedNumber.substring(0, _dialedNumber.length - 1);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 16),
            // Close handle
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 24),
            // Number display
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      _dialedNumber.isEmpty ? '' : _dialedNumber,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 36,
                        fontWeight: FontWeight.w300,
                        letterSpacing: 2,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  if (_dialedNumber.isNotEmpty)
                    IconButton(
                      onPressed: _removeDigit,
                      icon: const Icon(Icons.backspace_outlined),
                      color: Colors.grey[600],
                    ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            // Dialpad grid
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildRow([
                      ('1', ''),
                      ('2', 'ABC'),
                      ('3', 'DEF'),
                    ]),
                    _buildRow([
                      ('4', 'GHI'),
                      ('5', 'JKL'),
                      ('6', 'MNO'),
                    ]),
                    _buildRow([
                      ('7', 'PQRS'),
                      ('8', 'TUV'),
                      ('9', 'WXYZ'),
                    ]),
                    _buildRow([
                      ('*', ''),
                      ('0', '+'),
                      ('#', ''),
                    ]),
                  ],
                ),
              ),
            ),
            // Call button
            Padding(
              padding: const EdgeInsets.only(bottom: 32),
              child: FloatingActionButton(
                onPressed: () {
                  if (_dialedNumber.isNotEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Llamando a $_dialedNumber...'),
                        duration: const Duration(seconds: 2),
                      ),
                    );
                  }
                },
                backgroundColor: const Color(0xFF34A853),
                shape: const CircleBorder(),
                child: const Icon(Icons.call, color: Colors.white, size: 30),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRow(List<(String, String)> buttons) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: buttons
          .map((b) => DialButton(
                number: b.$1,
                letters: b.$2,
                onTap: () => _addDigit(b.$1),
              ))
          .toList(),
    );
  }
}
