import 'dart:convert';
import 'dart:io';

/// Reads `test/fixtures/<path>` (bodies from docs/API.md, or from the
/// local backend's answers) as decoded JSON.
Object? fixture(String path) =>
    jsonDecode(File('test/fixtures/$path').readAsStringSync());
