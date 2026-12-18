import 'package:dgte_degrees/features/landing/data/landing_contacts.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'built_in_contacts_provider.g.dart';

/// The agency's Messenger link, office address and opening hours, until app-config sends them
/// (`frontend_needs.md`). Not set yet: fill them in from the agency's real details, never
/// placeholders.
@riverpod
LandingContacts builtInContacts(Ref ref) => const LandingContacts();
