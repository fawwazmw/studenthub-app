import 'dart:async';
import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:dio/dio.dart';
import 'package:archive/archive_io.dart';

import '../../../../shared/theme/app_colors.dart';
import '../../../../shared/widgets/app_toast.dart';
import '../../../../shared/widgets/web3_decorations.dart';
import '../../../../shared/domain/providers/dio_network_service_provider.dart';
import '../../../../shared/domain/models/note.dart';
import '../providers/state/notes_notifier.dart';

// Saber Editor import
import '../../../saber_editor/pages/editor/editor.dart' as saber;
import '../../../saber_editor/data/file_manager/file_manager.dart';

@RoutePage()
class NotesScreen extends ConsumerStatefulWidget {
  const NotesScreen({super.key});

  @override
  ConsumerState<NotesScreen> createState() => _NotesScreenState();
}

class _NotesScreenState extends ConsumerState<NotesScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  final Dio _fileDownloader = Dio();

  // Removed hardcoded notes - now using API data
  final _titleCtrl = TextEditingController();
  final _contentCtrl = TextEditingController();
  String _selectedCategory = 'study';
  String _search = '';
  int? _editingNoteId;

  final _categories = const [
    _Category('study', 'Study', AppColors.primary),
    _Category('personal', 'Personal', Color(0xFFFF6B6B)),
    _Category('reminder', 'Reminder', AppColors.warning),
    _Category('project', 'Project', AppColors.accent),
  ];

  // Filter notes based on search query
  List<Note> get _filtered {
    final state = ref.watch(notesNotifierProvider);
    final notes = state.notes;
    
    if (_search.isEmpty) return notes;
    
    final query = _search.toLowerCase();
    return notes.where((n) =>
        n.title.toLowerCase().contains(query) ||
        n.content.toLowerCase().contains(query)).toList();
  }

  Future<Uint8List?> _readBytesWithRetry(String relPath, {int attempts = 15, Duration delay = const Duration(milliseconds: 150)}) async {
    final file = FileManager.getFile(relPath);
    for (int i = 0; i < attempts; i++) {
      try {
        if (await file.exists()) {
          final bytes = await file.readAsBytes();
          if (bytes.isNotEmpty) return bytes;
        }
      } catch (_) {}
      await Future.delayed(delay);
    }
    return null;
  }

  Future<String?> _packageSba(String basePath) async {
    try {
      final mainPath = basePath + saber.Editor.extension;
      final mainBytes = await _readBytesWithRetry(mainPath);
      if (mainBytes == null) return null;

      final archive = Archive();
      const mainName = 'main.sbn2';
      archive.addFile(ArchiveFile(mainName, mainBytes.length, mainBytes));

      // add assets: .sbn2.0, .sbn2.1, ... and preview .p if exists
      for (int i = 0; ; i++) {
        final asset = await _readBytesWithRetry('$mainPath.$i', attempts: 3, delay: const Duration(milliseconds: 80));
        if (asset == null) break;
        archive.addFile(ArchiveFile('$mainName.$i', asset.length, asset));
      }
      final preview = await _readBytesWithRetry('$mainPath.p', attempts: 2, delay: const Duration(milliseconds: 50));
      if (preview != null && preview.isNotEmpty) {
        archive.addFile(ArchiveFile('$mainName.p', preview.length, preview));
      }

      final zipBytes = ZipEncoder().encode(archive);
      if (zipBytes == null) return null;

      final tempPath = '${Directory.systemTemp.path}/handwriting-${DateTime.now().millisecondsSinceEpoch}.sba';
      final tempFile = File(tempPath);
      await tempFile.writeAsBytes(zipBytes, flush: true);
      return tempFile.path;
    } catch (_) {
      return null;
    }
  }

  Future<void> _waitForNonEmptyFile(String notePath) async {
    final file = FileManager.getFile(notePath + saber.Editor.extension);
    for (int i = 0; i < 15; i++) {
      if (await file.exists()) {
        final len = await file.length().catchError((_) => 0);
        if (len > 0) return;
      }
      await Future.delayed(const Duration(milliseconds: 200));
    }
  }

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(seconds: 60),
      vsync: this,
    )..repeat();
    
    // Load notes from API
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(notesNotifierProvider.notifier).loadNotes();
    });
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _contentCtrl.dispose();
    _animationController.dispose();
    super.dispose();
  }

  void _openAdd() {
    setState(() {
      _editingNoteId = null;
      _titleCtrl.text = '';
      _contentCtrl.text = '';
      _selectedCategory = 'study';
    });
    _openModal();
  }

  // Edit existing text note
  void _openTextEdit(Note note) {
    setState(() {
      _editingNoteId = note.id;
      _titleCtrl.text = note.title;
      _contentCtrl.text = note.content;
      _selectedCategory = note.category;
    });
    _openModal();
  }

  void _openModal() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _buildNoteModal(),
    );
  }

  Future<void> _save() async {
    if (_titleCtrl.text.trim().isEmpty) {
      AppToast.warning('Title cannot be empty');
      return;
    }

    final notifier = ref.read(notesNotifierProvider.notifier);

    if (_editingNoteId == null) {
      final createdNote = await notifier.createNote(
        title: _titleCtrl.text,
        content: _contentCtrl.text,
        category: _selectedCategory,
        isHandwriting: false,
      );

      if (createdNote != null) {
        Navigator.pop(context);
        AppToast.success('Note created!');
      } else {
        final state = ref.read(notesNotifierProvider);
        AppToast.error(state.error ?? 'Failed to create note');
      }
    } else {
      final success = await notifier.updateNote(
        id: _editingNoteId!,
        title: _titleCtrl.text,
        content: _contentCtrl.text,
        category: _selectedCategory,
      );

      if (success) {
        Navigator.pop(context);
        AppToast.success('Note updated!');
      } else {
        final state = ref.read(notesNotifierProvider);
        AppToast.error(state.error ?? 'Failed to update note');
      }
    }
  }

  Future<void> _delete(int noteId) async {
    final notifier = ref.read(notesNotifierProvider.notifier);
    final success = await notifier.deleteNote(noteId);
    
    if (success) {
      AppToast.success('Note deleted');
    } else {
      final state = ref.read(notesNotifierProvider);
      AppToast.error(state.error ?? 'Failed to delete note');
    }
  }

  String _handwritingRelativePath(int noteId) => '/handwriting/$noteId';

  String _resolveFileBaseUrl() {
    final env = ref.read(envInfoProvider);
    return env.connectionString.replaceFirst(RegExp(r'/api/?$'), '');
  }

  Future<void> _createHandwritingNoteAndOpen() async {
    final notifier = ref.read(notesNotifierProvider.notifier);
    final defaultTitle = 'Handwriting ${DateFormat('MMM d, HH:mm').format(DateTime.now())}';
    final note = await notifier.createNote(
      title: defaultTitle,
      content: 'Handwriting note',
      category: _selectedCategory,
      isHandwriting: true,
    );

    if (note == null) {
      final state = ref.read(notesNotifierProvider);
      AppToast.error(state.error ?? 'Failed to create handwriting note');
      return;
    }

    await _openHandwritingEditor(
      noteId: note.id,
      notePath: _handwritingRelativePath(note.id),
      noteTitle: note.title,
    );
  }

  Future<void> _openExistingHandwritingNote(Note note) async {
    final relativePath = _handwritingRelativePath(note.id);
    final remoteUrl = note.fileUrl;
    if (remoteUrl != null && remoteUrl.isNotEmpty) {
      await _downloadHandwritingFile(remoteUrl, relativePath);
    }

    await _openHandwritingEditor(
      noteId: note.id,
      notePath: relativePath,
      noteTitle: note.title,
    );
  }

  Future<void> _downloadHandwritingFile(String remoteUrl, String relativePath) async {
    try {
      final resolvedUrl = remoteUrl.startsWith('http')
          ? remoteUrl
          : '${_resolveFileBaseUrl()}$remoteUrl';

      if (resolvedUrl.toLowerCase().endsWith('.sba')) {
        // Download to temp then import
        final tempPath = '${Directory.systemTemp.path}/handwriting-${DateTime.now().millisecondsSinceEpoch}.sba';
        await _fileDownloader.download(
          resolvedUrl,
          tempPath,
          options: Options(responseType: ResponseType.bytes),
        );
        final importedBase = await FileManager.importFile(tempPath, '/handwriting/', extension: '.sba');
        if (importedBase != null && importedBase != relativePath) {
          // Move imported main file (with assets) to expected relativePath
          await FileManager.moveFile(importedBase + saber.Editor.extension, relativePath + saber.Editor.extension);
        }
        try { await File(tempPath).delete(); } catch (_) {}
      } else {
        final File file = FileManager.getFile(relativePath + saber.Editor.extension);
        await file.parent.create(recursive: true);
        await _fileDownloader.download(
          resolvedUrl,
          file.path,
          options: Options(responseType: ResponseType.bytes),
        );
      }
    } catch (e) {
      AppToast.error('Failed to download handwriting note');
    }
  }

  Future<void> _openHandwritingEditor({
    required int noteId,
    required String notePath,
    required String noteTitle,
  }) async {
    StreamSubscription<FileOperation>? sub;
    try {
      // Sync to backend whenever the editor saves the main .sbn2 file
      sub = FileManager.fileWriteStream.stream.listen((op) {
        if (op.type != FileOperationType.write) return;
        final matches = op.filePath == notePath || op.filePath.toString().endsWith(notePath);
        if (matches) {
          _syncHandwritingNote(noteId, notePath);
        }
      });

      await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => saber.Editor(
            path: notePath,
            customTitle: noteTitle,
          ),
        ),
      );
      // Wait briefly to ensure editor has flushed to disk, then final sync
      await _waitForNonEmptyFile(notePath);
      await _syncHandwritingNote(noteId, notePath);
    } catch (e) {
      AppToast.error('Failed to open editor: $e');
    } finally {
      await sub?.cancel();
    }
  }

  Future<void> _syncHandwritingNote(int noteId, String notePath) async {
    final file = FileManager.getFile(notePath + saber.Editor.extension);
    if (!await file.exists()) return;
    // Skip upload if file is empty; wait briefly for save to complete
    for (int i = 0; i < 10; i++) {
      final len = await file.length().catchError((_) => 0);
      if (len > 0) break;
      await Future.delayed(const Duration(milliseconds: 150));
    }

    // Package main file and its assets into a single SBA archive
    final sbaPath = await _packageSba(notePath);
    if (sbaPath == null) {
      AppToast.error('Failed to package handwriting note');
      return;
    }

    final notifier = ref.read(notesNotifierProvider.notifier);
    final note = await notifier.uploadHandwritingFile(
      id: noteId,
      filePath: sbaPath,
    );
    if (note == null) {
      final state = ref.read(notesNotifierProvider);
      AppToast.error(state.error ?? 'Failed to save handwriting note');
    } else {
      AppToast.success('Handwriting note saved');
    }

    // cleanup temp sba
    try { await File(sbaPath).delete(); } catch (_) {}
  }

  Color _getCategoryColor(String category) {
    return _categories
        .firstWhere((c) => c.key == category, orElse: () => _categories.first)
        .color;
  }

  String _getCategoryLabel(String category) {
    return _categories
        .firstWhere((c) => c.key == category, orElse: () => _categories.first)
        .label;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: isDark
              ? [AppColors.bgDark, const Color(0xFF1A1B3E), AppColors.bgDark]
              : [const Color(0xFFF5F7FA), const Color(0xFFE8EDF2), const Color(0xFFF5F7FA)],
          ),
        ),
        child: Stack(
          children: [
            // Animated mesh gradient
            if (isDark)
              Positioned.fill(
                child: AnimatedBuilder(
                  animation: _animationController,
                  builder: (context, child) {
                    return CustomPaint(
                      painter: _MeshGradientPainter(_animationController.value),
                    );
                  },
                ),
              ),

            // Main content
            SafeArea(
              child: Column(
                children: [
                  // Header
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const GradientText(
                          text: 'My Notes',
                          gradient: AppColors.gradientWarning,
                          style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.w900,
                            letterSpacing: -1,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '${ref.watch(notesNotifierProvider).notes.length} notes',
                          style: TextStyle(
                            fontSize: 14,
                            color: theme.textTheme.bodyMedium?.color?.withOpacity(0.7),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 20),

                        // Search bar
                        TextField(
                          onChanged: (v) => setState(() => _search = v),
                          style: TextStyle(
                            color: theme.textTheme.bodyLarge?.color,
                            fontSize: 15,
                          ),
                          decoration: InputDecoration(
                            hintText: 'Search notes...',
                            hintStyle: TextStyle(
                              color: theme.textTheme.bodyMedium?.color?.withOpacity(0.5),
                            ),
                            prefixIcon: const Icon(
                              Icons.search,
                              color: AppColors.warning,
                            ),
                            filled: true,
                            fillColor: theme.colorScheme.surface,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16),
                              borderSide: BorderSide(
                                color: theme.dividerColor,
                                width: 1,
                              ),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16),
                              borderSide: BorderSide(
                                color: theme.dividerColor,
                                width: 1,
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16),
                              borderSide: BorderSide(
                                color: AppColors.warning,
                                width: 1.5,
                              ),
                            ),
                            contentPadding: const EdgeInsets.symmetric(
                              vertical: 16,
                              horizontal: 16,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Notes list
                  Expanded(
                    child: _filtered.isEmpty
                        ? Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.note_outlined,
                                  size: 64,
                                  color: theme.textTheme.bodyMedium?.color?.withOpacity(0.5),
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  _search.isEmpty
                                      ? 'No notes yet'
                                      : 'No notes found',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w600,
                                    color: theme.textTheme.bodyMedium?.color?.withOpacity(0.7),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  _search.isEmpty
                                      ? 'Tap + to create your first note'
                                      : 'Try different keywords',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: theme.textTheme.bodyMedium?.color?.withOpacity(0.5),
                                  ),
                                ),
                              ],
                            ),
                          )
                        : ListView.builder(
                            padding: const EdgeInsets.fromLTRB(20, 0, 20, 100),
                            itemCount: _filtered.length,
                            itemBuilder: (context, i) {
                              final note = _filtered[i];
                              final color = _getCategoryColor(note.category);
                              return _NoteCard(
                                note: note,
                                color: color,
                                categoryLabel:
                                    _getCategoryLabel(note.category),
                                onTap: () {
                                  if (note.isHandwriting) {
                                    _openExistingHandwritingNote(note);
                                  } else {
                                    _openTextEdit(note);
                                  }
                                }, // Tap = handwriting editor for handwriting notes
                                onDelete: () => _delete(note.id),
                              );
                            },
                          ),
                  ),
                ],
              ),
            ),

            // FAB - Main button for handwriting
            Positioned(
              bottom: 112, // 20 (margin) + 72 (nav height) + 20 (spacing)
              right: 20,
              child: GestureDetector(
                onTap: _createHandwritingNoteAndOpen, // Open handwriting editor for new note
                child: Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    gradient: AppColors.gradientWarning,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.warning.withOpacity(0.5),
                        blurRadius: 20,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.draw,
                    color: Colors.white,
                    size: 32,
                  ),
                ),
              ),
            ),
            
            // Secondary FAB for text notes
            Positioned(
              bottom: 112, // Same level
              right: 100, // Left of main FAB
              child: GestureDetector(
                onTap: _openAdd, // Original text note modal
                child: Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [AppColors.primary, AppColors.accent],
                    ),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primary.withOpacity(0.4),
                        blurRadius: 16,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.text_fields,
                    color: Colors.white,
                    size: 28,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNoteModal() {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Container(
        height: MediaQuery.of(context).size.height * 0.85,
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          border: Border(
            top: BorderSide(color: theme.dividerColor),
            left: BorderSide(color: theme.dividerColor),
            right: BorderSide(color: theme.dividerColor),
          ),
        ),
        child: Column(
          children: [
            // Handle
            Container(
              margin: const EdgeInsets.only(top: 12),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: theme.dividerColor,
                borderRadius: BorderRadius.circular(2),
              ),
            ),

            // Header
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GradientText(
                    text: _editingNoteId == null ? 'New Note' : 'Edit Note',
                    gradient: AppColors.gradientWarning,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: Icon(
                      Icons.close,
                      color: theme.textTheme.bodyMedium?.color?.withOpacity(0.7),
                    ),
                  ),
                ],
              ),
            ),

            // Form
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title
                    Text(
                      'Title',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: theme.textTheme.bodyLarge?.color,
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _titleCtrl,
                      style: TextStyle(
                        color: theme.textTheme.bodyLarge?.color,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                      decoration: InputDecoration(
                        hintText: 'Enter note title...',
                        hintStyle: TextStyle(
                          color: theme.textTheme.bodyMedium?.color?.withOpacity(0.5),
                        ),
                        filled: true,
                        fillColor: isDark ? AppColors.bgCard : Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide(
                            color: isDark ? AppColors.border : Colors.grey.shade300,
                            width: 1,
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide(
                            color: isDark ? AppColors.border : Colors.grey.shade300,
                            width: 1,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide(
                            color: AppColors.warning,
                            width: 1.5,
                          ),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 16,
                          horizontal: 16,
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Category
                    Text(
                      'Category',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: theme.textTheme.bodyLarge?.color,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: _categories.map((cat) {
                        final selected = _selectedCategory == cat.key;
                        return GestureDetector(
                          onTap: () =>
                              setState(() => _selectedCategory = cat.key),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 10,
                            ),
                            decoration: BoxDecoration(
                              color: selected
                                  ? cat.color
                                  : (isDark ? AppColors.bgCardLight : Colors.grey.shade100),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: selected
                                    ? cat.color
                                    : (isDark ? AppColors.border : Colors.grey.shade300),
                                width: 2,
                              ),
                            ),
                            child: Text(
                              cat.label,
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: selected
                                    ? Colors.white
                                    : theme.textTheme.bodyMedium?.color?.withOpacity(0.7),
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),

                    const SizedBox(height: 20),

                    // Content
                    Text(
                      'Content',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: theme.textTheme.bodyLarge?.color,
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _contentCtrl,
                      maxLines: 8,
                      style: TextStyle(
                        color: theme.textTheme.bodyLarge?.color,
                        fontSize: 15,
                        height: 1.5,
                      ),
                      decoration: InputDecoration(
                        hintText: 'Write your note here...',
                        hintStyle: TextStyle(
                          color: theme.textTheme.bodyMedium?.color?.withOpacity(0.5),
                        ),
                        filled: true,
                        fillColor: isDark ? AppColors.bgCard : Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide(
                            color: isDark ? AppColors.border : Colors.grey.shade300,
                            width: 1,
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide(
                            color: isDark ? AppColors.border : Colors.grey.shade300,
                            width: 1,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide(
                            color: AppColors.warning,
                            width: 1.5,
                          ),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 16,
                          horizontal: 16,
                        ),
                      ),
                    ),

                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),

            // Save button
            Padding(
              padding: const EdgeInsets.all(20),
              child: SizedBox(
                width: double.infinity,
                height: 56,
                child: Container(
                  decoration: BoxDecoration(
                    gradient: AppColors.gradientWarning,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.warning.withOpacity(0.4),
                        blurRadius: 20,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: ElevatedButton(
                    onPressed: _save,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      shadowColor: Colors.transparent,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.save, color: Colors.white),
                        const SizedBox(width: 12),
                        Text(
                          _editingNoteId == null ? 'Create Note' : 'Update Note',
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Note Card Widget
class _NoteCard extends StatelessWidget {
  final Note note;
  final Color color;
  final String categoryLabel;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  const _NoteCard({
    required this.note,
    required this.color,
    required this.categoryLabel,
    required this.onTap,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        child: GlassContainer(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                children: [
                  // Category badge
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: color.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(
                        color: color.withOpacity(0.4),
                      ),
                  ),
                  child: Text(
                    categoryLabel,
                    style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: color,
                      ),
                    ),
                  ),
                  const Spacer(),
                  // Date
                  Text(
                    DateFormat('MMM d, yyyy').format(note.createdAt),
                    style: TextStyle(
                      fontSize: 12,
                      color: theme.textTheme.bodyMedium?.color?.withOpacity(0.5),
                    ),
                  ),
                  const SizedBox(width: 8),
                  // Delete button
                  GestureDetector(
                    onTap: onDelete,
                    child: Icon(
                      Icons.delete_outline,
                      size: 20,
                      color: AppColors.error.withOpacity(0.7),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // Title
              Text(
                note.title,
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: theme.textTheme.bodyLarge?.color,
                  height: 1.3,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),

              // Content
              if (note.content.isNotEmpty) ...[
                const SizedBox(height: 8),
                Text(
                  note.content,
                  style: TextStyle(
                    fontSize: 14,
                    color: theme.textTheme.bodyMedium?.color?.withOpacity(0.7),
                    height: 1.5,
                  ),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

// Category Model
class _Category {
  final String key;
  final String label;
  final Color color;

  const _Category(this.key, this.label, this.color);
}

// Mesh Gradient Painter
class _MeshGradientPainter extends CustomPainter {
  final double animation;

  _MeshGradientPainter(this.animation);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;

    // Create subtle animated gradient blobs with smoother animation
    for (int i = 0; i < 3; i++) {
      final offset = (animation + i * 0.33) % 1.0;
      
      // Smoother movement using sine wave
      final x = size.width * (0.3 + i * 0.2 + math.sin(offset * 2 * math.pi) * 0.1);
      final y = size.height * (0.3 + math.sin(offset * 2 * math.pi + i) * 0.15);

      paint.shader = RadialGradient(
        colors: [
          AppColors.warning.withOpacity(0.04),
          AppColors.warning.withOpacity(0.0),
        ],
      ).createShader(
        Rect.fromCircle(
          center: Offset(x, y),
          radius: size.width * 0.45,
        ),
      );

      canvas.drawCircle(Offset(x, y), size.width * 0.45, paint);
    }
  }

  @override
  bool shouldRepaint(_MeshGradientPainter oldDelegate) => true;
}
