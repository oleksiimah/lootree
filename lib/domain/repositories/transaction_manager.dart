abstract class TransactionManager {
  /// Executes a block of code within a single database transaction.
  Future<T> execute<T>(Future<T> Function() action);
}
