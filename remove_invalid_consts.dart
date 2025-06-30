import 'dart:io';

void main() {
  final directory = Directory.current;
  final dartFiles = directory.listSync(recursive: true).where((f) => f is File && f.path.endsWith('.dart'));

  final widgetsToCheck = ['TextStyle', 'EdgeInsets', 'Container', 'Padding', 'SizedBox'];
  final runtimeSuffixes = ['.sp', '.w', '.h', '.r'];

  for (final file in dartFiles) {
    final path = file.path;
    final content = File(path).readAsLinesSync();

    final newContent = <String>[];

    bool inConstWidget = false;
    bool removeConst = false;
    int parenBalance = 0;

    for (var line in content) {
      final trimmed = line.trim();

      // Start of a const TextStyle (or other)
      if (!inConstWidget && RegExp(r'^.*const\s+(' + widgetsToCheck.join('|') + r')\s*\(').hasMatch(trimmed)) {
        inConstWidget = true;
        parenBalance = _countParentheses(trimmed);
        removeConst = runtimeSuffixes.any((s) => trimmed.contains(s));

        // If it's a one-liner and already balanced, remove const inline
        if (parenBalance == 0 && removeConst) {
          line = line.replaceFirst('const ', '');
          inConstWidget = false;
          removeConst = false;
        }
      } else if (inConstWidget) {
        parenBalance += _countParentheses(trimmed);
        if (!removeConst && runtimeSuffixes.any((s) => trimmed.contains(s))) {
          removeConst = true;
        }
        if (parenBalance == 0) {
          if (removeConst) {
            // Go back to previous lines to remove 'const'
            for (int i = newContent.length - 1; i >= 0; i--) {
              if (newContent[i].contains('const ') && widgetsToCheck.any((w) => newContent[i].contains(w))) {
                newContent[i] = newContent[i].replaceFirst('const ', '');
                break;
              }
            }
          }
          inConstWidget = false;
          removeConst = false;
        }
      }

      newContent.add(line);
    }

    final newFileContent = newContent.join('\n');
    if (newFileContent != content.join('\n')) {
      File(path).writeAsStringSync(newFileContent);
      print('✅ Fixed: $path');
    }
  }

  print('\n🎯 All invalid `const` removed where necessary.');
}

int _countParentheses(String line) {
  return '('.allMatches(line).length - ')'.allMatches(line).length;
}
