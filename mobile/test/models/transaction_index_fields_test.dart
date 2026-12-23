import 'package:flutter_test/flutter_test.dart';
import 'package:sure_mobile/models/offline_transaction.dart';
import 'package:sure_mobile/models/transaction.dart';

Map<String, dynamic> _json({
  String amount = r'$100.13',
  String classification = 'expense',
  Map<String, dynamic> extra = const {},
}) =>
    {
      'id': 'tx_1',
      'account': {'id': 'acct_1'},
      'name': 'Groceries',
      'date': '2026-06-01',
      'amount': amount,
      'currency': 'USD',
      'classification': classification,
      ...extra,
    };

void main() {
  group('Transaction index fields (#4422)', () {
    test('parses amount_decimal, kind, excluded and split_parent', () {
      final t = Transaction.fromJson(_json(extra: {
        'amount_decimal': '100.1250',
        'kind': 'loan_payment',
        'excluded': true,
        'split_parent': true,
      }));

      expect(t.amountDecimal, '100.1250');
      expect(t.kind, 'loan_payment');
      expect(t.excluded, isTrue);
      expect(t.splitParent, isTrue);
    });

    test('leaves the fields null for servers that do not send them', () {
      final t = Transaction.fromJson(_json());

      expect(t.amountDecimal, isNull);
      expect(t.kind, isNull);
      expect(t.excluded, isNull);
      expect(t.splitParent, isNull);
    });

    test('does not send the read-only fields back to the API', () {
      final t = Transaction.fromJson(_json(extra: {
        'amount_decimal': '1.5',
        'kind': 'standard',
        'excluded': false,
        'split_parent': false,
      }));

      expect(
        t.toJson().keys,
        isNot(anyOf(contains('amount_decimal'), contains('kind'),
            contains('excluded'), contains('split_parent'))),
      );
    });

    test('round-trips through the offline database map', () {
      final offline = OfflineTransaction.fromTransaction(
        Transaction.fromJson(_json(extra: {
          'amount_decimal': '-40.5',
          'kind': 'standard',
          'excluded': true,
          'split_parent': true,
        })),
        localId: 'local_1',
      );

      final map = offline.toDatabaseMap();
      expect(map['amount_decimal'], '-40.5');
      expect(map['kind'], 'standard');
      expect(map['excluded'], 1);
      expect(map['split_parent'], 1);

      final restored = OfflineTransaction.fromDatabaseMap(map);
      expect(restored.amountDecimal, '-40.5');
      expect(restored.kind, 'standard');
      expect(restored.excluded, isTrue);
      expect(restored.splitParent, isTrue);
      expect(restored.toTransaction().splitParent, isTrue);
    });

    test('reads rows cached before the columns existed as unknown', () {
      final map = OfflineTransaction.fromTransaction(
        Transaction.fromJson(_json()),
        localId: 'local_1',
      ).toDatabaseMap()
        ..remove('amount_decimal')
        ..remove('kind')
        ..remove('excluded')
        ..remove('split_parent');

      final restored = OfflineTransaction.fromDatabaseMap(map);
      expect(restored.amountDecimal, isNull);
      expect(restored.splitParent, isNull);
    });

    test('a server sync updates the split flag, e.g. after an unsplit', () {
      final cached = OfflineTransaction.fromTransaction(
        Transaction.fromJson(_json(extra: {
          'amount_decimal': '100.13',
          'split_parent': true,
          'excluded': true,
        })),
        localId: 'local_1',
      );

      final merged = cached.mergeServerTransaction(
        Transaction.fromJson(_json(extra: {
          'amount_decimal': '100.13',
          'split_parent': false,
          'excluded': false,
        })),
        accountId: 'acct_1',
      );

      expect(merged.splitParent, isFalse);
      expect(merged.excluded, isFalse);
    });

    test('a changed amount drops a stale exact amount', () {
      final cached = OfflineTransaction.fromTransaction(
        Transaction.fromJson(_json(extra: {'amount_decimal': '100.13'})),
        localId: 'local_1',
      );

      // An older server sends no amount_decimal.
      final merged = cached.mergeServerTransaction(
        Transaction.fromJson(_json(amount: r'$90.00')),
        accountId: 'acct_1',
      );
      expect(merged.amountDecimal, isNull);

      expect(cached.copyWith(amount: r'$90.00').amountDecimal, isNull);
      expect(cached.copyWith(name: 'Renamed').amountDecimal, '100.13');
    });
  });
}
