import 'resume_opener_stub.dart'
    if (dart.library.js_interop) 'resume_opener_web.dart'
    if (dart.library.io) 'resume_opener_io.dart'
    as impl;

/// Opens the bundled resume PDF on any platform.
///
/// * Web: opens the asset URL in a new browser tab (view / download).
/// * Android & iOS: copies the bundled PDF to a cache file and opens it with
///   the system PDF viewer.
abstract final class ResumeOpener {
  static Future<bool> open({
    required String assetPath,
    required String fileName,
  }) {
    return impl.openResume(assetPath: assetPath, fileName: fileName);
  }
}
