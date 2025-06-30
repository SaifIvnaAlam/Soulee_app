import 'dart:io';

void main() {
  final directory = Directory.current;

  final dartFiles = directory.listSync(recursive: true).where((f) => f is File && f.path.endsWith('.dart'));

  final importLine = "import 'package:flutter_screenutil/flutter_screenutil.dart';";

  for (var file in dartFiles) {
    final path = file.path;
    final content = File(path).readAsStringSync();

    if (content.contains('.sp') || content.contains('.w') || content.contains('.h') || content.contains('.r')) {
      if (!content.contains(importLine)) {
        // Add the import after the first import
        final updated = content.replaceFirstMapped(
          RegExp("(import\\s+['\"].+?['\"];)", multiLine: true),
          (match) => '${match.group(0)}\n$importLine',
        );
        File(path).writeAsStringSync(updated);
        print('✅ Added import to: $path');
      }
    }
  }

  print('\n🎉 Done updating imports.');
}
