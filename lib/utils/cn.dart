/// shadcn-style `cn()`: joins class strings; see [cnMerge] for conflict resolution.
///
/// Pass complete Tailwind class literals only (never build fragments like `'p-$n'`),
/// otherwise Tailwind cannot detect them.
String cn(List<String?> parts) => cnMerge(parts);

const _displays = {
  'hidden', 'block', 'inline', 'inline-block', 'flex', 'inline-flex', 'grid', 'inline-grid', 'contents', //
};
const _textSizes = {'xs', 'sm', 'base', 'lg', 'xl', '2xl', '3xl', '4xl', '5xl', '6xl', '7xl', '8xl', '9xl'};
const _fontWeights = {'thin', 'light', 'normal', 'medium', 'semibold', 'bold', 'extrabold', 'black'};
final _group = RegExp(r'^(rounded|shadow|gap|h|w|px|py|pt|pr|pb|pl|p|bg|text|font|border)(?:-(.+))?$');

/// Conflict group of a utility (without variant prefix), or null when it is not tracked.
String? _groupOf(String utility) {
  if (_displays.contains(utility)) return 'display';
  final m = _group.firstMatch(utility);
  if (m == null) return null;
  final name = m.group(1)!;
  final rest = m.group(2);
  switch (name) {
    case 'text':
      return rest != null && _textSizes.contains(rest) ? 'text-size' : 'text-color';
    case 'font':
      return rest != null && _fontWeights.contains(rest) ? 'font-weight' : null;
    case 'border':
      if (rest != null && RegExp(r'^([lrtbxyse]|spacing|collapse|separate|solid|dashed|dotted|double|none)(-|$)').hasMatch(rest)) return null;
      return rest == null || RegExp(r'^[0-9]+$').hasMatch(rest) ? 'border-width' : 'border-color';
    case 'bg':
      return rest != null && RegExp(r'^(none|gradient|linear|radial|conic|\[url|cover|center)').hasMatch(rest) ? null : 'bg-color';
    case 'shadow':
      return rest != null && RegExp(r'^(sm|md|lg|xl|2xl|none|inner|\[)').hasMatch(rest) || rest == null
          ? 'shadow'
          : 'shadow-color';
    default:
      return name;
  }
}

/// Like [cn] but a later class replaces earlier ones of the same utility group and variant
/// (minimal tailwind-merge: display, rounded, shadow, gap, h, w, p/px/py, bg/text color, font weight, border).
String cnMerge(List<String?> parts) {
  final tokens = parts.where((p) => p != null && p.isNotEmpty).expand((p) => p!.split(RegExp(r'\s+'))).toList();
  final keys = tokens.map((t) {
    final i = t.lastIndexOf(':');
    final prefix = i < 0 ? '' : t.substring(0, i + 1);
    final g = _groupOf(i < 0 ? t : t.substring(i + 1));
    return g == null ? null : '$prefix$g';
  }).toList();
  const covers = {
    'p': {'px', 'py', 'pt', 'pr', 'pb', 'pl'},
    'px': {'pr', 'pl'},
    'py': {'pt', 'pb'},
  };
  final out = <String>[];
  final outKeys = <String?>[];
  for (var i = 0; i < tokens.length; i++) {
    final k = keys[i];
    if (k != null) {
      if (keys.indexOf(k, i + 1) != -1) continue; // a later token of the same group wins
      final c = k.substring(k.lastIndexOf(':') + 1);
      final prefix = k.substring(0, k.length - c.length);
      final covered = covers[c];
      if (covered != null) {
        for (var j = out.length - 1; j >= 0; j--) {
          if (outKeys[j] != null && covered.any((x) => outKeys[j] == '$prefix$x')) {
            out.removeAt(j);
            outKeys.removeAt(j);
          }
        }
      }
    }
    out.add(tokens[i]);
    outKeys.add(k);
  }
  return out.join(' ');
}
