class RecentTransactionPojo {
  final String serviceOf;
  final double? associatedId;
  final num? categoryId;

  RecentTransactionPojo({
    required this.serviceOf,
    this.associatedId,
    this.categoryId,
  });
}
