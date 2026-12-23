import 'package:dgte_degrees/core/network/api_client.dart';
import 'package:dgte_degrees/core/network/api_page.dart';
import 'package:dgte_degrees/features/account/data/account.dart';
import 'package:dgte_degrees/features/account/data/device_session.dart';

/// The signed-in customer's account and devices (docs/API.md, *The account*, *Devices*).
class AccountRepository {
  AccountRepository(this._api);

  final ApiClient _api;

  /// The account, read again from Firebase first, so an email verified or changed shows.
  Future<Account> me() => _api.get('me', decode: _account);

  /// Changes the details; an empty middle name or number is cleared.
  Future<Account> save({
    required String firstName,
    required String middleName,
    required String lastName,
    required String contactNumber,
  }) => _api.patch(
    'me',
    body: {
      'first_name': firstName,
      'middle_name': middleName.isEmpty ? null : middleName,
      'last_name': lastName,
      'contact_number': contactNumber.isEmpty ? null : contactNumber,
    },
    decode: _account,
  );

  Future<void> changePassword({
    required String current,
    required String password,
  }) => _api.putNoContent(
    'me/password',
    body: {
      'current_password': current,
      'password': password,
      'password_confirmation': password,
    },
  );

  /// Has the verification email sent again, and gives the message to show.
  Future<String> resendVerification() => _api.post(
    'me/email/verification-notification',
    decode: (data) => (data! as Map<String, Object?>)['message']! as String,
  );

  Future<void> delete() => _api.delete('me');

  /// The devices the customer is signed in on, most recently used first.
  Future<ApiPage<DeviceSession>> devices() =>
      _api.getPage('auth/sessions', item: DeviceSession.fromJson);

  /// The devices after those, from a page's [ApiPage.next].
  Future<ApiPage<DeviceSession>> moreDevices(Uri next) =>
      _api.getPage('$next', item: DeviceSession.fromJson);

  /// Signs out every device but this one, and gives how many.
  Future<int> signOutOthers() => _api.post(
    'auth/logout-all',
    decode: (data) => (data! as Map<String, Object?>)['signed_out']! as int,
  );

  static Account _account(Object? data) =>
      Account.fromJson(data! as Map<String, Object?>);
}
