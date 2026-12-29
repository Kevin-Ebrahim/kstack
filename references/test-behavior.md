# Testing observable behavior

Name the consumer and what it can observe, such as a return value, a specific error, a persisted change or an event. A compile-time constraint can also be the contract.

Try two changes in your head or in a disposable copy.

- **Break the behavior.** Return the wrong value, skip an effect or do it twice. Would the test fail? Derive the expectation from the requirement. Watch for assertions on data built by the test itself or expectations calculated by the code under test.
- **Keep the behavior and change the internals.** Would the test survive a different helper, call order or storage representation? Remove dependencies on those details unless the contract requires them.

An empty cart must never trigger a charge. A check that the payment service received no request tests that promise. Pair it with a case that does send a charge to show the check can see one. Asserting which private helper made the decision would tie the test to the implementation.
