import 'package:isar_community/isar.dart';
import '../../../domain/repositories/transaction_manager.dart';

class IsarTransactionManager implements TransactionManager {
  final Isar _isar;

  IsarTransactionManager(this._isar);

  @override
  Future<T> execute<T>(Future<T> Function() action) {
    // Isar natively supports wrapping multiple async calls in one transaction
    return _isar.writeTxn(() async {
      return await action();
    });
  }
}
