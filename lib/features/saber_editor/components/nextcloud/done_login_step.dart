// Stub for Nextcloud done login step - NOT USED

import 'package:flutter/material.dart';

class DoneLoginStep extends StatelessWidget {
  final VoidCallback? recheckCurrentStep;
  
  const DoneLoginStep({super.key, this.recheckCurrentStep});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text('Login complete'),
    );
  }
}
