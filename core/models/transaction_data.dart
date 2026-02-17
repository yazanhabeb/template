enum TransactionStatus { completed, pending, failed }

class Transaction {
  final String id; // مثال: #1234
  final String type; // مثال: Gift, Withdrawal
  final String date; // مثال: Aug 5, 2025 - 8:32 PM
  final double amount; // مبلغ المعاملة
  final TransactionStatus status;

  Transaction({
    required this.id,
    required this.type,
    required this.date,
    required this.amount,
    required this.status,
  });
}