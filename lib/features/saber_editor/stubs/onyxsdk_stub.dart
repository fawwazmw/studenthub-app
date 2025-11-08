// Stub for onyxsdk_pen package (E-ink pen support)

import 'package:flutter/widgets.dart';

class OnyxSdkPenArea extends StatelessWidget {
  final Widget child;
  
  const OnyxSdkPenArea({Key? key, required this.child}) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    return child;
  }
}

class OnyxSdkPen {
  static Future<bool> isOnyxDevice() async => false;
}
