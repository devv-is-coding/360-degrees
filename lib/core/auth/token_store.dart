/// Where the session token is kept between launches. The token does not expire
/// (docs/API.md, *Tokens*), so it must stay on this device only.
abstract interface class TokenStore {
  Future<String?> read();

  Future<void> write(String token);

  Future<void> delete();
}
