// Stub for pdfrx package

import 'dart:typed_data';
import 'package:flutter/material.dart';

class PdfDocument {
  static Future<PdfDocument> openFile(String path) async {
    return PdfDocument();
  }
  
  static Future<PdfDocument> openData(Uint8List data) async {
    return PdfDocument();
  }
}

class PdfPageView extends StatelessWidget {
  final PdfDocument? document;
  final int pageNumber;
  final BoxDecoration? decoration;
  
  const PdfPageView({
    super.key,
    this.document,
    required this.pageNumber,
    this.decoration,
  });
  
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: decoration,
      child: const Center(
        child: Icon(Icons.picture_as_pdf, size: 48, color: Colors.grey),
      ),
    );
  }
}

class PdfViewer extends StatelessWidget {
  final dynamic controller;
  
  const PdfViewer({super.key, this.controller});
  
  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text('PDF Viewer not available'),
    );
  }
}

class PdfViewerController {
  static Future<PdfViewerController> asset(String assetName) async {
    return PdfViewerController();
  }
}

/// Stub function for resizing images
/// In a real implementation, this would use image processing library
Future<ByteData?> resizeImage(
  Uint8List bytes, {
  required int width,
  required int height,
}) async {
  // Return null to indicate no resizing (use original)
  return null;
}
