// Stub for Nextcloud login step - NOT USED

import 'package:flutter/material.dart';

class NcLoginStep extends StatelessWidget {
  final VoidCallback? recheckCurrentStep;
  
  const NcLoginStep({super.key, this.recheckCurrentStep});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text('Nextcloud login not available'),
    );
  }
}
