// Stub for Nextcloud encryption login step - NOT USED

import 'package:flutter/material.dart';

class EncLoginStep extends StatelessWidget {
  final VoidCallback? recheckCurrentStep;
  
  const EncLoginStep({super.key, this.recheckCurrentStep});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text('Nextcloud encryption not available'),
    );
  }
}
