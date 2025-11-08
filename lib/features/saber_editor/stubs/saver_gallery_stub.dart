// Stub for saver_gallery package

import 'dart:typed_data';

class SaverGallery {
  static Future<bool> saveImage(
    dynamic bytes, {
    String? name,
    String? fileName,
    String? androidRelativePath,
    bool skipIfExists = false,
    bool isReturnPathOfIOS = false,
  }) async {
    // Stub: do nothing, return success
    print('SaverGallery stub: Would save image $fileName to $androidRelativePath');
    return true;
  }
  
  static Future<bool> saveFile({
    required String file,
    String? name,
    String? fileName,
    String? androidRelativePath,
    String? androidExistNotSave,
    bool skipIfExists = false,
  }) async {
    // Stub: do nothing, return success
    print('SaverGallery stub: Would save file $name');
    return true;
  }
}
