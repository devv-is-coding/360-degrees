import 'package:json_annotation/json_annotation.dart';

/// Where a chat with an agent stands (docs/API.md, *Chat with the agency*, `status`). One the
/// app does not know reads as [unknown].
@JsonEnum(fieldRename: FieldRename.snake)
enum ChatStatus {
  /// Nobody has taken it yet.
  waiting,

  /// An agent took it: messages can be sent.
  active,

  /// Ended by either side.
  closed,

  /// Withdrawn before anyone took it.
  cancelled,
  unknown;

  /// The status Firestore calls [name].
  static ChatStatus fromName(Object? name) =>
      values.asNameMap()['$name'] ?? unknown;
}
