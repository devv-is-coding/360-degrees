/// [text] as a Dart string literal in single quotes, exactly as it is. Each `{name}` of
/// [placeholders] becomes that variable.
String dartText(String text, {Iterable<String> placeholders = const []}) {
  final escaped = text
      .replaceAll(r'\', r'\\')
      .replaceAll("'", r"\'")
      .replaceAll(r'$', r'\$')
      .replaceAllMapped(RegExp(r'\{(\w+)\}(\w?)'), (match) {
        final name = match[1]!;
        final next = match[2]!;
        if (!placeholders.contains(name)) return match[0]!;
        return next.isEmpty ? '\$$name' : '\${$name}$next';
      });
  return "'$escaped'";
}
