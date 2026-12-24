import 'package:dgte_degrees/features/landing/data/landing_contacts.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'built_in_contacts_provider.g.dart';

/// Contact details built into the page, for what the agency has not set in app-config, which
/// wins. None now: only the agency's real details may go here, never placeholders.
@riverpod
LandingContacts builtInContacts(Ref ref) => const LandingContacts();
