// Hardcoded strings untuk Saber Editor
// Bilingual: Indonesia (default) & English
// ignore_for_file: non_constant_identifier_names, constant_identifier_names

import 'package:flutter/material.dart';

// Hardcoded strings untuk Saber Editor
// Bilingual: Indonesia (default) & English
// ignore_for_file: non_constant_identifier_names, constant_identifier_names

class HardcodedStrings {
  final appInfo = const _AppInfo();
  final common = const _Common();
  final editor = const _Editor();
  final home = const _Home();
  final settings = const _Settings();
  final login = const _Login();
  final logs = const _Logs();
  final sentry = const _Sentry2();
  final update = const _Update();
  final profile = const _Profile();
  
  const HardcodedStrings();
}

class _Profile {
  final quickLinks = 'Tautan cepat'; // Quick links
  final title = 'Profil'; // Profile
  
  const _Profile();
}

class _Update {
  final title = 'Pembaruan Tersedia'; // Update Available
  final message = 'Versi baru sudah tersedia'; // New version available
  final downloadNow = 'Unduh Sekarang'; // Download Now
  final downloadNotAvailableYet = 'Unduhan belum tersedia'; // Download not available yet
  final later = 'Nanti'; // Later
  final update = 'Perbarui'; // Update
  final updateAvailable = 'Pembaruan tersedia'; // Update available
  final updateAvailableDescription = 'Versi baru aplikasi sudah tersedia'; // New version available
  
  const _Update();
}

class _Sentry2 {
  final askAgain = 'Tanyakan lagi nanti?'; // Ask again later?
  final consent = const _SentryConsent();
  final desc = 'Bantu tingkatkan Saber dengan mengirimkan laporan crash'; // Help improve Saber
  final letMeChoose = 'Biarkan saya memilih'; // Let me choose
  final title = 'Laporan Crash'; // Crash Reports
  final useTheApp = 'Gunakan aplikasi'; // Use the app
  
  const _Sentry2();
}

class _SentryConsent {
  final answers = const _SentryConsentAnswers();
  final askedAgainLater = 'Ditanyakan lagi nanti'; // Asked again later
  final denied = 'Ditolak'; // Denied
  final description = const _SentryConsentDescription();
  final granted = 'Diizinkan'; // Granted
  final title = 'Laporan Crash'; // Crash Reports
  
  const _SentryConsent();
}

class _SentryConsentDescription {
  final currentlyOff = 'Saat ini dinonaktifkan'; // Currently disabled
  final currentlyOn = 'Saat ini diaktifkan'; // Currently enabled
  InlineSpan learnMoreInPrivacyPolicy({required InlineSpan Function(String) linkToPrivacyPolicy}) {
    return TextSpan(children: [
      const TextSpan(text: 'Pelajari lebih lanjut di '),
      linkToPrivacyPolicy('kebijakan privasi'),
    ]);
  }
  final question = 'Bantu tingkatkan Saber dengan mengirimkan laporan crash?'; // Help improve Saber?
  final scope = 'Laporan crash hanya akan dikirim saat terjadi error'; // Crash reports only sent when error occurs
  
  const _SentryConsentDescription();
}

class _SentryConsentAnswers {
  final allow = 'Izinkan'; // Allow
  final alwaysAllow = 'Selalu izinkan'; // Always allow
  final alwaysDeny = 'Selalu tolak'; // Always deny
  final deny = 'Tolak'; // Deny
  final later = 'Nanti'; // Later
  final no = 'Tidak'; // No
  final yes = 'Ya'; // Yes
  
  const _SentryConsentAnswers();
}

class _AppInfo {
  final debug = 'Debug Build';
  final dirty = 'Dirty Build';
  final licenseButton = 'Lisensi'; // License
  String licenseNotice({required int buildYear}) => 'Saber © 2021-$buildYear Adil Hanney.\nSaber adalah perangkat lunak gratis dan open-source.';
  final privacyPolicyButton = 'Kebijakan Privasi'; // Privacy Policy
  final sponsorButton = 'Dukung Proyek'; // Sponsor Project
  
  const _AppInfo();
}

class _Common {
  final cancel = 'Batal'; // Cancel
  final done = 'Selesai'; // Done
  final continueBtn = 'Lanjut'; // Continue
  
  const _Common();
}

class _Editor {
  final colors = const _Colors();
  final hud = const _Hud();
  final imageOptions = const _ImageOptions();
  final menu = const _Menu();
  final newerFileFormat = const _NewerFileFormat();
  final pages = 'Halaman'; // Pages
  final penOptions = const _PenOptions();
  final pens = const _Pens();
  final quill = const _Quill();
  final selectionBar = const _SelectionBar();
  final toolbar = const _Toolbar();
  final untitled = 'Tanpa Judul'; // Untitled
  final needsToSaveBeforeExiting = 'Menyimpan perubahan...'; // Saving changes...
  
  const _Editor();
}

class _Colors {
  final black = 'Hitam'; // Black
  final blue = 'Biru'; // Blue
  final colorPicker = 'Pilih Warna'; // Color Picker
  String customBrightnessHue({required String b, required String h}) => '$b $h'; // Custom brightness and hue
  final customBrightnessHueLabel = 'Kecerahan & Hue Kustom'; // Custom Brightness & Hue
  String customHue({required String h}) => 'Hue $h'; // Custom hue
  final customHueLabel = 'Hue Kustom'; // Custom Hue
  final cyan = 'Cyan';
  final dark = 'gelap'; // dark
  final darkGrey = 'Abu-abu Gelap'; // Dark Grey
  final green = 'Hijau'; // Green
  final grey = 'Abu-abu'; // Grey
  final light = 'terang'; // light
  final lightGrey = 'Abu-abu Terang'; // Light Grey
  final orange = 'Oranye'; // Orange
  final pastelBlue = 'Biru Pastel'; // Pastel Blue
  final pastelCyan = 'Cyan Pastel'; // Pastel Cyan
  final pastelGreen = 'Hijau Pastel'; // Pastel Green
  final pastelOrange = 'Oranye Pastel'; // Pastel Orange
  final pastelPink = 'Pink Pastel'; // Pastel Pink
  final pastelPurple = 'Ungu Pastel'; // Pastel Purple
  final pastelRed = 'Merah Pastel'; // Pastel Red
  final pastelYellow = 'Kuning Pastel'; // Pastel Yellow
  final pink = 'Pink';
  final purple = 'Ungu'; // Purple
  final red = 'Merah'; // Red
  final white = 'Putih'; // White
  final yellow = 'Kuning'; // Yellow
  
  const _Colors();
}

class _Hud {
  final lockAxisAlignedPan = 'Kunci geser horizontal/vertikal'; // Lock to horizontal/vertical panning
  final lockSingleFingerPan = 'Nonaktifkan geser satu jari'; // Disable one-finger panning
  final lockZoom = 'Kunci zoom'; // Lock zoom
  final unlockAxisAlignedPan = 'Buka kunci geser horizontal/vertikal'; // Unlock horizontal/vertical panning
  final unlockSingleFingerPan = 'Aktifkan geser satu jari'; // Enable one-finger panning
  final unlockZoom = 'Buka kunci zoom'; // Unlock zoom
  
  const _Hud();
}

class _ImageOptions {
  final delete = 'Hapus'; // Delete
  final download = 'Unduh'; // Download
  final invertible = 'Dapat dibalik'; // Invertible
  final removeAsBackground = 'Hapus sebagai latar belakang'; // Remove as background
  final setAsBackground = 'Atur sebagai latar belakang'; // Set as background
  final title = 'Opsi Gambar'; // Image Options
  
  const _ImageOptions();
}

class _Menu {
  final backgroundImageFit = 'Penyesuaian Gambar Latar'; // Background Image Fit
  final backgroundPattern = 'Pola Latar Belakang'; // Background Pattern
  final bgPatterns = const _BgPatterns();
  final boxFits = const _BoxFits();
  final clearAllPages = 'Hapus semua halaman'; // Clear all pages
  String clearPage({required dynamic page, int? totalPages}) {
    final pageStr = page.toString();
    if (totalPages != null) {
      return 'Hapus halaman $pageStr/$totalPages'; // Clear page X/Y
    }
    return 'Hapus halaman $pageStr'; // Clear page X
  }
  final clearPageLabel = 'Hapus halaman'; // Clear page
  final deletePage = 'Hapus halaman'; // Delete page
  final duplicatePage = 'Gandakan halaman'; // Duplicate page
  final import = 'Impor'; // Import
  final insertPage = 'Sisipkan halaman'; // Insert page
  final lineHeight = 'Tinggi baris'; // Line height
  final lineHeightDescription = 'Atur tinggi baris untuk kertas bergaris'; // Set line height for lined paper
  final lineThickness = 'Ketebalan garis'; // Line thickness
  final lineThicknessDescription = 'Atur ketebalan garis untuk kertas bergaris'; // Set line thickness for lined paper
  final watchServer = 'Pantau pembaruan di server'; // Watch for updates on server
  final watchServerReadOnly = 'Edit dinonaktifkan saat memantau server'; // Editing disabled while watching server
  
  const _Menu();
}

class _BgPatterns {
  final college = 'Bergaris kampus'; // College-ruled
  final collegeRtl = 'Bergaris kampus (kanan ke kiri)'; // College-ruled (RTL)
  final cornell = 'Cornell';
  final dots = 'Titik-titik'; // Dots
  final grid = 'Kotak-kotak'; // Grid
  final lined = 'Bergaris'; // Lined
  final none = 'Kosong'; // Blank
  final staffs = 'Paranada'; // Staffs
  final tablature = 'Tablatur'; // Tablature
  
  const _BgPatterns();
}

class _BoxFits {
  final contain = 'Muat'; // Contain
  final cover = 'Penuh'; // Cover
  final fill = 'Regangkan'; // Stretch
  
  const _BoxFits();
}

class _NewerFileFormat {
  final allowEditing = 'Izinkan edit'; // Allow editing
  final readOnlyMode = 'Mode hanya-baca'; // Read-only mode
  final subtitle = 'Catatan ini dibuat dengan versi yang lebih baru'; // This note was created with a newer version
  final title = 'Format file lebih baru'; // Newer file format
  
  const _NewerFileFormat();
}

class _PenOptions {
  final size = 'Ukuran'; // Size
  final color = 'Warna'; // Color
  final pressure = 'Sensitivitas tekanan'; // Pressure sensitivity
  final taper = 'Meruncing'; // Taper
  
  const _PenOptions();
}

class _Pens {
  final ballpointPen = 'Pulpen'; // Ballpoint Pen
  final fountainPen = 'Pena air mancur'; // Fountain Pen
  final highlighter = 'Stabilo'; // Highlighter
  final laserPointer = 'Penunjuk laser'; // Laser Pointer
  final pencil = 'Pensil'; // Pencil
  final shapePen = 'Pena bentuk'; // Shape Pen
  
  const _Pens();
}

class _Quill {
  final typeSomething = 'Ketik sesuatu...'; // Type something...
  
  const _Quill();
}

class _SelectionBar {
  final delete = 'Hapus'; // Delete
  final duplicate = 'Gandakan'; // Duplicate
  
  const _SelectionBar();
}

class _Toolbar {
  final export = 'Ekspor'; // Export
  final exportAs = 'Ekspor sebagai'; // Export as
  final fullscreen = 'Layar penuh'; // Fullscreen
  final photo = 'Foto'; // Photo
  final text = 'Teks'; // Text
  final toggleColors = 'Ganti warna'; // Toggle colors
  final toggleEraser = 'Penghapus'; // Toggle eraser
  final toggleFingerDrawing = 'Gambar jari'; // Toggle finger drawing
  final undo = 'Batalkan'; // Undo
  final redo = 'Ulangi'; // Redo
  final select = 'Pilih'; // Select
  
  const _Toolbar();
}

class _Home {
  final backFolder = '(Kembali)'; // (Back)
  final create = const _Create();
  final createNewNote = 'Buat catatan baru'; // Create new note
  final deleteFolder = const _DeleteFolder();
  final deleteNote = 'Hapus catatan'; // Delete note  - Simple string, not object
  final deleteNoteObject = const _DeleteNote(); // Object version
  final invalidFormat = 'Format file tidak valid'; // Invalid file format
  final moveNote = const _MoveNote();
  final newFolder = const _NewFolder();
  final newNote = 'Catatan baru'; // New note
  final noFiles = 'Tidak ada file'; // No files
  final noPreviewAvailable = 'Pratinjau tidak tersedia'; // No preview available
  final rename = 'Ubah nama'; // Rename
  final renameFolder = const _RenameFolder();
  final renameNote = const _RenameNote();
  final tabs = const _HomeTabs();
  final titles = const _HomeTitles();
  final tooltips = const _HomeTooltips();
  final welcome = 'Selamat datang di Saber'; // Welcome to Saber
  
  const _Home();
}

class _Create {
  final createNote = 'Buat catatan'; // Create note
  final importNote = 'Impor catatan'; // Import note
  final newNote = 'Catatan baru'; // New note
  
  const _Create();
}

class _NewFolder {
  final folderName = 'Nama folder'; // Folder name
  final folderNameContainsSlash = 'Nama folder tidak boleh mengandung /'; // Folder name cannot contain /
  final folderNameEmpty = 'Nama folder tidak boleh kosong'; // Folder name cannot be empty
  final folderNameExists = 'Folder sudah ada'; // Folder already exists
  final newFolder = 'Folder baru'; // New folder
  final create = 'Buat'; // Create
  
  const _NewFolder();
}

class _DeleteNote {
  final deleteNote = 'Hapus catatan'; // Delete note
  String deleteName({required String p}) => 'Hapus "$p"?'; // Delete "$p"?
  
  const _DeleteNote();
}

class _DeleteFolder {
  final alsoDeleteContents = 'Juga hapus semua catatan di dalam folder ini'; // Also delete all notes inside this folder
  final cancel = 'Batal'; // Cancel
  final delete = 'Hapus'; // Delete
  final deleteFolder = 'Hapus folder'; // Delete folder
  String deleteName({required String p}) => 'Hapus "$p"?'; // Delete "$p"?
  final findAnother = 'Cari folder lain'; // Find another folder
  final isEmpty = 'Folder kosong'; // Folder is empty
  final successfullyDeleted = 'Folder berhasil dihapus'; // Folder successfully deleted
  
  const _DeleteFolder();
}

class _MoveNote {
  final cancel = 'Batal'; // Cancel
  final conflicting = 'Sudah ada catatan dengan nama ini'; // A note with this name already exists
  final create = 'Buat'; // Create
  final createFolder = 'Buat folder'; // Create folder
  final move = 'Pindah'; // Move
  final moveFolder = 'Pindah folder'; // Move folder
  final moveNote = 'Pindah catatan'; // Move note
  String moveName({required String f}) => 'Pindah "$f"'; // Move "$f"
  String moveNotes({required int n}) => 'Pindah $n catatan'; // Move $n notes
  final multipleRenamedTo = 'Beberapa catatan sudah diubah nama menjadi:'; // Multiple notes renamed to:
  final newFolder = 'Folder baru'; // New folder
  String numberRenamedTo({required int n}) => '$n catatan sudah diubah nama'; // $n notes renamed
  String renamedTo({required String newName}) => 'Diubah nama menjadi $newName'; // Renamed to $newName
  final renameNote = 'Ubah nama catatan'; // Rename note
  final selectFolder = 'Pilih folder'; // Select folder
  
  const _MoveNote();
}

class _RenameFolder {
  final cancel = 'Batal'; // Cancel
  final cannotRename = 'Tidak dapat mengubah nama folder'; // Cannot rename folder
  final conflicting = 'Sudah ada folder dengan nama ini'; // A folder with this name already exists
  final folderName = 'Nama folder'; // Folder name
  final folderNameContainsSlash = 'Nama folder tidak boleh mengandung /'; // Folder name cannot contain /
  final folderNameEmpty = 'Nama folder tidak boleh kosong'; // Folder name cannot be empty
  final folderNameExists = 'Folder sudah ada'; // Folder already exists
  final rename = 'Ubah nama'; // Rename
  final renameFolder = 'Ubah nama folder'; // Rename folder
  final successfullyRenamed = 'Folder berhasil diubah namanya'; // Folder successfully renamed
  
  const _RenameFolder();
}

class _RenameNote {
  final noteName = 'Nama catatan'; // Note name
  final noteNameEmpty = 'Nama catatan tidak boleh kosong'; // Note name cannot be empty
  final noteNameContainsSlash = 'Nama catatan tidak boleh mengandung /'; // Note name cannot contain /
  final noteNameExists = 'Catatan sudah ada'; // Note already exists
  final rename = 'Ubah nama'; // Rename
  final renameNote = 'Ubah nama catatan'; // Rename note
  
  const _RenameNote();
}

class _HomeTabs {
  final browse = 'Jelajah'; // Browse
  final home = 'Beranda'; // Home
  final recent = 'Terbaru'; // Recent
  final settings = 'Pengaturan'; // Settings
  final whiteboard = 'Papan tulis'; // Whiteboard
  
  const _HomeTabs();
}

class _HomeTitles {
  final browse = 'Jelajah'; // Browse
  final home = 'Catatan terbaru'; // Recent notes
  final settings = 'Pengaturan'; // Settings
  final whiteboard = 'Papan tulis'; // Whiteboard
  
  const _HomeTitles();
}

class _HomeTooltips {
  final exportNote = 'Ekspor catatan'; // Export note
  final newNote = 'Catatan baru'; // New note
  final showUpdateDialog = 'Tampilkan dialog pembaruan'; // Show update dialog
  
  const _HomeTooltips();
}

class _Settings {
  final accentColorPicker = const _AccentColorPicker();
  final autosave = 'Penyimpanan otomatis'; // Autosave
  final autosaveDisabled = 'Penyimpanan otomatis dinonaktifkan'; // Autosave disabled
  final axisDirections = const ['Atas', 'Kanan', 'Bawah', 'Kiri']; // Top, Right, Bottom, Left
  final customDataDir = const _CustomDataDir();
  final layoutSizes = const _LayoutSizes();
  final openDataDir = 'Buka folder Saber'; // Open Saber folder
  final pencilSoundSetting = const _PencilSoundSetting();
  final prefCategories = const _PrefCategories();
  final prefDescriptions = const _PrefDescriptions();
  final prefLabels = const _PrefLabels();
  final reset = const _Reset();
  final resyncEverything = 'Sinkronkan ulang semuanya'; // Resync everything
  final settings = 'Pengaturan'; // Settings
  final shapeRecognitionDisabled = 'Pengenalan bentuk dinonaktifkan'; // Shape recognition disabled
  final systemLanguage = 'Bahasa sistem'; // System language
  final themeModes = const _ThemeModes();
  
  const _Settings();
}

class _PencilSoundSetting {
  final off = 'Mati'; // Off
  final onButNotInSilentMode = 'Hidup (kecuali mode senyap)'; // On (except silent mode)
  final onAlways = 'Selalu hidup'; // Always on
  
  const _PencilSoundSetting();
}

class _AccentColorPicker {
  final pickAColor = 'Pilih warna'; // Pick a color
  
  const _AccentColorPicker();
}

class _CustomDataDir {
  final cancel = 'Batal'; // Cancel
  final mustBeDoneSyncing = 'Pastikan sinkronisasi selesai sebelum mengubah direktori'; // Make sure syncing is complete
  final mustBeEmpty = 'Direktori yang dipilih harus kosong'; // Selected directory must be empty
  final select = 'Pilih'; // Select
  final unsupported = 'Lokasi folder kustom belum didukung di platform ini'; // Custom folder location not supported
  
  const _CustomDataDir();
}

class _LayoutSizes {
  final auto = 'Otomatis'; // Auto
  final phone = 'Ponsel'; // Phone
  final tablet = 'Tablet';
  
  const _LayoutSizes();
}

class _PrefCategories {
  final advanced = 'Lanjutan'; // Advanced
  final editor = 'Editor';
  final general = 'Umum'; // General
  final performance = 'Performa'; // Performance
  final writing = 'Menulis'; // Writing
  
  const _PrefCategories();
}

class _PrefDescriptions {
  final allowInsecureConnections = 'Izinkan koneksi tidak aman ke server Nextcloud'; // Allow insecure connections
  final autosave = 'Jeda penyimpanan otomatis'; // Autosave delay
  final autoClearWhiteboardOnExit = 'Bersihkan papan tulis setelah keluar aplikasi'; // Clear whiteboard after exit
  final autoStraightenLines = 'Luruskan garis panjang tanpa menggunakan pena bentuk'; // Straighten lines automatically
  final disableEraserAfterUse = 'Otomatis kembali ke pena setelah menggunakan penghapus'; // Auto switch back to pen
  final editorPromptRename = 'Anda dapat mengubah nama catatan nanti'; // You can rename notes later
  final hideFingerDrawing = const _HideFingerDrawing();
  final hideHomeBackgrounds = 'Untuk tampilan lebih bersih'; // For cleaner look
  final hyperlegibleFont = 'Atkinson Hyperlegible meningkatkan keterbacaan'; // Improves readability
  final maxImageSize = 'Gambar lebih besar dari ini akan dikompres'; // Images larger than this will be compressed
  final pencilSoundSetting = const _PencilSoundSettingDesc();
  final preferGreyscale = 'Untuk layar e-ink'; // For e-ink displays
  final printPageIndicators = 'Tampilkan indikator halaman di ekspor'; // Show page indicators in exports
  final sentry = const _Sentry();
  final shapeRecognitionDelay = 'Jeda pengenalan bentuk'; // Shape recognition delay
  final shouldAlwaysAlertForUpdates = 'Beritahu saya tentang pembaruan segera'; // Tell me about updates ASAP
  final simplifiedHomeLayout = 'Atur tinggi tetap untuk setiap pratinjau catatan'; // Set fixed height for note preview
  
  const _PrefDescriptions();
}

class _PencilSoundSettingDesc {
  final off = 'Efek suara dinonaktifkan'; // Sound effect disabled
  final onButNotInSilentMode = 'Efek suara aktif kecuali mode senyap'; // Sound effect on except silent mode
  final onAlways = 'Efek suara selalu aktif'; // Sound effect always on
  
  const _PencilSoundSettingDesc();
}

class _HideFingerDrawing {
  final fixedOff = 'Gambar jari dinonaktifkan permanen'; // Finger drawing fixed as disabled
  final fixedOn = 'Gambar jari diaktifkan permanen'; // Finger drawing fixed as enabled
  final shown = 'Mencegah toggle tidak sengaja'; // Prevents accidental toggling
  
  const _HideFingerDrawing();
}

class _Sentry {
  final active = 'Laporan crash diaktifkan'; // Crash reports enabled
  final activeUntilRestart = 'Diaktifkan sampai restart aplikasi'; // Enabled until restart
  final inactive = 'Laporan crash dinonaktifkan'; // Crash reports disabled
  final inactiveUntilRestart = 'Dinonaktifkan sampai restart aplikasi'; // Disabled until restart
  
  const _Sentry();
}

class _PrefLabels {
  final allowInsecureConnections = 'Izinkan koneksi tidak aman'; // Allow insecure connections
  final appTheme = 'Tema aplikasi'; // App theme
  final autoClearWhiteboardOnExit = 'Bersihkan papan tulis saat keluar'; // Clear whiteboard on exit
  final autoStraightenLines = 'Luruskan garis otomatis'; // Auto straighten lines
  final autosave = 'Penyimpanan otomatis'; // Autosave
  final autosaveDelay = 'Jeda penyimpanan otomatis'; // Autosave delay
  final customAccentColor = 'Warna aksen kustom'; // Custom accent color
  final customDataDir = 'Folder Saber kustom'; // Custom Saber folder
  final disableEraserAfterUse = 'Nonaktifkan penghapus setelah digunakan'; // Disable eraser after use
  final editorAutoInvert = 'Balik catatan otomatis di mode gelap'; // Auto invert notes in dark mode
  final editorFingerDrawing = 'Gambar dengan jari'; // Finger drawing
  final editorPromptRename = 'Tanyakan untuk mengubah nama catatan'; // Prompt to rename notes
  final editorToolbarAlignment = 'Posisi toolbar editor'; // Editor toolbar alignment
  final editorToolbarShowInFullscreen = 'Tampilkan toolbar di layar penuh'; // Show toolbar in fullscreen
  final hideFingerDrawingToggle = 'Sembunyikan toggle gambar jari'; // Hide finger drawing toggle
  final hideHomeBackgrounds = 'Sembunyikan latar belakang di beranda'; // Hide backgrounds on home
  final hyperlegibleFont = 'Font Hyperlegible'; // Hyperlegible font
  final layoutSize = 'Ukuran layout'; // Layout size
  final locale = 'Bahasa'; // Language
  final maxImageSize = 'Ukuran gambar maksimal'; // Max image size
  final pencilSoundSetting = 'Efek suara pensil'; // Pencil sound effect
  final platform = 'Platform';
  final preferGreyscale = 'Lebih suka warna abu-abu'; // Prefer greyscale colors
  final printPageIndicators = 'Cetak indikator halaman'; // Print page indicators
  final recentColorsLength = 'Panjang warna terbaru'; // Recent colors length
  final recentColorsDontSavePresets = 'Jangan simpan warna preset di warna terbaru'; // Don't save presets
  final sentry = 'Kirim laporan crash'; // Send crash reports
  final shapeRecognitionDelay = 'Jeda pengenalan bentuk'; // Shape recognition delay
  final shouldAlwaysAlertForUpdates = 'Selalu beritahu tentang pembaruan'; // Always alert for updates
  final shouldCheckForUpdates = 'Cek pembaruan'; // Check for updates
  final simplifiedHomeLayout = 'Layout beranda sederhana'; // Simplified home layout
  
  const _PrefLabels();
}

class _Reset {
  final button = 'Reset';
  final title = 'Reset pengaturan ini?'; // Reset this setting?
  
  const _Reset();
}

class _ThemeModes {
  final dark = 'Gelap'; // Dark
  final light = 'Terang'; // Light
  final system = 'Sistem'; // System
  
  const _ThemeModes();
}

class _Login {
  final faq = 'FAQ';
  final form = const _LoginForm();
  final notYou = 'Bukan Anda?'; // Not you?
  final signup = 'Belum punya akun? Daftar sekarang'; // Don't have account? Sign up
  final status = const _LoginStatus();
  final title = 'Masuk'; // Login
  
  const _Login();
}

class _LoginForm {
  final encPassword = 'Password enkripsi'; // Encryption password
  final login = 'Masuk'; // Login
  final ncPassword = 'Password Nextcloud'; // Nextcloud password
  final password = 'Password';
  final url = 'URL Server'; // Server URL
  final username = 'Nama pengguna'; // Username
  
  const _LoginForm();
}

class _LoginStatus {
  final almostDone = 'Hampir selesai'; // Almost done
  String hi({required String u}) => 'Hai, $u!'; // Hi, $u!
  final loggedIn = 'Sudah masuk'; // Logged in
  final loggedOut = 'Belum masuk'; // Logged out
  final tapToLogin = 'Ketuk untuk masuk'; // Tap to login
  
  const _LoginStatus();
}

class _Logs {
  final debuggingInfo = 'Log berisi info debugging'; // Logs contain debugging info
  final logs = 'Log'; // Logs
  final noLogs = 'Tidak ada log'; // No logs
  final useTheApp = 'Gunakan aplikasi untuk membuat log'; // Use the app to generate logs
  final viewLogs = 'Lihat log'; // View logs
  
  const _Logs();
}

// Global instance - replaces `t` variable
const t = HardcodedStrings();

// Stub classes for compatibility
class LocaleSettings {
  static AppLocale get currentLocale => AppLocale.id;
  String get languageTag => 'id';
}

class AppLocale {
  static const en = AppLocale._('en');
  static const id = AppLocale._('id');
  
  final String languageCode;
  final String? countryCode;
  
  const AppLocale._(this.languageCode, [this.countryCode]);
  
  String get languageTag => countryCode != null ? '${languageCode}_$countryCode' : languageCode;
}

class AppLocaleUtils {
  static List<Locale> get supportedLocales => const [Locale('id'), Locale('en')];
}

class TranslationProvider extends StatelessWidget {
  final Widget child;
  const TranslationProvider({super.key, required this.child});
  
  static InheritedLocaleData of(BuildContext context) {
    return InheritedLocaleData(locale: AppLocale.id);
  }
  
  @override
  Widget build(BuildContext context) => child;
}

class InheritedLocaleData {
  final AppLocale locale;
  const InheritedLocaleData({required this.locale});
  
  Locale get flutterLocale => Locale(locale.languageCode, locale.countryCode);
}
