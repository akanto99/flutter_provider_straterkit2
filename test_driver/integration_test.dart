// import 'dart:io';
//
//
// /// Saves screenshots taken by integration tests to $SHOT_DIR (default build/shots).
// Future<void> main() => integrationDriver(onScreenshot: (name, bytes, [args]) async {
//       final f = File('${Platform.environment['SHOT_DIR'] ?? 'build/shots'}/$name.png')..createSync(recursive: true);
//       f.writeAsBytesSync(bytes);
//       return true;
//     });
