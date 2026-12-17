import 'dart:convert';
import 'dart:io';

/// Reads `test/fixtures/<path>` (bodies copied verbatim from docs/API.md) as decoded JSON.
Object? fixture(String path) =>
    jsonDecode(File('test/fixtures/$path').readAsStringSync());
