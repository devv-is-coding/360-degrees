import 'package:dgte_degrees/core/app_config/contacts.dart';
import 'package:dgte_degrees/features/landing/data/landing_contacts.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final builtIn = LandingContacts(
    messenger: Uri.parse('https://m.me/example'),
    address: 'Rizal Boulevard, Dumaguete City',
    hours: 'Mon–Sat, 8 AM – 5 PM',
  );

  test('app-config adds its email and phone to the built-in details', () {
    final contacts = builtIn.withConfig(
      const Contacts(email: 'hello@example.com', phone: '+63 35 123 4567'),
    );

    expect(contacts.messenger, Uri.parse('https://m.me/example'));
    expect(contacts.address, 'Rizal Boulevard, Dumaguete City');
    expect(contacts.hours, 'Mon–Sat, 8 AM – 5 PM');
    expect(contacts.email, 'hello@example.com');
    expect(contacts.phone, '+63 35 123 4567');
  });

  test("app-config's own details win over the built-in ones", () {
    final contacts = builtIn.withConfig(
      Contacts(
        email: null,
        phone: null,
        messengerUrl: Uri.parse('https://m.me/dumaguete-tours'),
        address: '12 Rizal Boulevard, Dumaguete',
        openingHours: 'Mon to Sat, 8 AM to 6 PM',
      ),
    );

    expect(contacts.messenger, Uri.parse('https://m.me/dumaguete-tours'));
    expect(contacts.address, '12 Rizal Boulevard, Dumaguete');
    expect(contacts.hours, 'Mon to Sat, 8 AM to 6 PM');
  });

  test('a Messenger link that is not a web page is left out', () {
    final contacts = const LandingContacts().withConfig(
      Contacts(
        email: null,
        phone: null,
        messengerUrl: Uri.parse('javascript:alert(1)'),
      ),
    );

    expect(contacts.messenger, isNull);
  });

  test('without app-config the built-in details stand alone', () {
    final contacts = builtIn.withConfig(null);

    expect(contacts.address, 'Rizal Boulevard, Dumaguete City');
    expect(contacts.email, isNull);
    expect(contacts.phone, isNull);
    expect(contacts.isEmpty, isFalse);
  });

  test('blank values count as not set', () {
    final contacts = const LandingContacts(address: '  ')
        .withConfig(const Contacts(email: '', phone: null));

    expect(contacts.address, isNull);
    expect(contacts.email, isNull);
    expect(contacts.isEmpty, isTrue);
  });
}
