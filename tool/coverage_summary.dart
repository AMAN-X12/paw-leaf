// ignore_for_file: avoid_print
// Run: flutter test --coverage   then   dart run tool/coverage_summary.dart
// Prints coverage per file (generated *.g.dart and *.freezed.dart files are skipped).
import 'dart:io';

void main() {
  final lines = File('coverage/lcov.info').readAsLinesSync();
  var file = '';
  var found = 0, hit = 0, totalFound = 0, totalHit = 0;
  final missing = <String, List<int>>{};

  void finish() {
    if (file.isEmpty || _generated(file)) return;
    final pct = found == 0 ? 100 : (hit * 100 / found).round();
    print('${pct.toString().padLeft(4)}%  $hit/$found  $file');
    totalFound += found;
    totalHit += hit;
  }

  for (final line in lines) {
    if (line.startsWith('SF:')) {
      file = line.substring(3);
      found = 0;
      hit = 0;
    } else if (line.startsWith('DA:')) {
      final parts = line.substring(3).split(',');
      found++;
      if (parts[1] != '0') {
        hit++;
      } else {
        missing.putIfAbsent(file, () => []).add(int.parse(parts[0]));
      }
    } else if (line == 'end_of_record') {
      finish();
    }
  }
  final total = totalFound == 0 ? 0 : (totalHit * 100 / totalFound).round();
  print('----\nTOTAL $total%  ($totalHit/$totalFound lines)');
  missing.forEach((f, l) {
    if (!_generated(f)) print('not run: $f -> ${l.take(8).join(', ')}');
  });
}

bool _generated(String f) => f.endsWith('.g.dart') || f.endsWith('.freezed.dart');
