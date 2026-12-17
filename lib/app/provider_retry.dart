/// Riverpod's retry policy for the whole app: providers never retry on their own.
///
/// Riverpod 3 retries a failed provider up to 10 times by default. Here the network layer owns
/// retries (`429` waits `Retry-After`, see `RateLimitInterceptor`), and a screen shows the
/// failure with a retry button at once: retrying a refusal (401, 403, 404, 422) changes
/// nothing, spends the API's rate limit, and would hide an offline state from the customer.
Duration? noProviderRetry(int retryCount, Object error) => null;
