/// Keeps whether the customer has read what happens to what they ask the assistant, and said
/// they are an adult.
abstract interface class AssistantConsentStore {
  Future<bool> read();

  Future<void> write({required bool given});
}
