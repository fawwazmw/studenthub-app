import 'dart:convert';
import 'dart:typed_data';

import 'package:studenthub_app/features/saber_editor/stubs/stow_codecs_stub.dart';

class Base64StowCodec extends AbstractCodec<Uint8List, String> {
  const Base64StowCodec();

  @override
  String encode(Uint8List input) => base64.encode(input);

  @override
  Uint8List decode(String encoded) => base64.decode(encoded);
}
