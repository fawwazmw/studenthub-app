import 'package:flutter/material.dart';
import 'package:studenthub_app/features/saber_editor/components/canvas/save_indicator.dart';
import 'package:studenthub_app/features/saber_editor/data/prefs.dart';
import 'package:studenthub_app/features/saber_editor/i18n/strings.g.dart';
import 'package:studenthub_app/features/saber_editor/pages/editor/editor.dart';

class Whiteboard extends StatelessWidget {
  const Whiteboard({super.key});

  static const String filePath = '/_whiteboard';

  static bool needsToAutoClearWhiteboard =
      stows.autoClearWhiteboardOnExit.value;

  static final _whiteboardKey =
      GlobalKey<EditorState>(debugLabel: 'whiteboard');

  static SavingState? get savingState =>
      _whiteboardKey.currentState?.savingState.value;
  static void triggerSave() {
    final editorState = _whiteboardKey.currentState;
    if (editorState == null) return;
    assert(editorState.savingState.value == SavingState.waitingToSave);
    editorState.saveToFile();
    editorState.snackBarNeedsToSaveBeforeExiting();
  }

  @override
  Widget build(BuildContext context) {
    return Editor(
      key: _whiteboardKey,
      path: filePath,
      customTitle: t.home.titles.whiteboard,
    );
  }
}
