/// Muted, looping background video. Only the web build has an implementation;
/// elsewhere (e.g. unit tests on the Dart VM) it renders nothing.
library;

export 'hero_video_stub.dart' if (dart.library.js_interop) 'hero_video_web.dart';
