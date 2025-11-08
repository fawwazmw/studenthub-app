import 'package:studenthub_app/features/saber_editor/stubs/stow_codecs_stub.dart';

enum SentryConsent {
  unknown,
  granted,
  denied;

  static const codec = EnumCodec(values);
}
