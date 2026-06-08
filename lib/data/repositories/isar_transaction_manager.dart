import 'package:isar_community/isar.dart';
import '../../../domain/repositories/transaction_manager.dart';

class IsarTransactionManager implements TransactionManager {
  final Isar _isar;

  // Tracks if a transaction is currently running in this manager instance
  bool _isTransactionActive = false;

  IsarTransactionManager(this._isar);

  @override
  Future<T> execute<T>(Future<T> Function() action) async {
    // If we are already inside an active transaction, just run the action directly
    // to prevent Isar from throwing a nested transaction error
    if (_isTransactionActive) {
      return await action();
    }

    _isTransactionActive = true;

    try {
      // Open a new database transaction
      return await _isar.writeTxn(() async {
        return await action();
      });
    } finally {
      // Ensure the flag is always reset, even if the action throws an exception
      _isTransactionActive = false;
    }
  }
}
