class PosTransaction {
  final int? id;
  final double totalPrice;
  final double totalProfit;
  final DateTime createdAt;

  PosTransaction({
    this.id,
    required this.totalPrice,
    required this.totalProfit,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'total_price': totalPrice,
      'total_profit': totalProfit,
      'created_at': createdAt.toIso8601String(),
    };
  }

  factory PosTransaction.fromMap(Map<String, dynamic> map) {
    return PosTransaction(
      id: map['id'] as int?,
      totalPrice: (map['total_price'] as num).toDouble(),
      totalProfit: (map['total_profit'] as num).toDouble(),
      createdAt: DateTime.parse(map['created_at'] as String),
    );
  }
}

