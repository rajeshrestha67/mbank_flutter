class RecentTransactionPojo {
  final String serviceOf;
  final bool hasAssociatedId;
  final bool hasCategoryId;
  final double associatedId;
  final double categoryId;

  RecentTransactionPojo({
    required this.serviceOf,
    required this.hasAssociatedId,
    required this.hasCategoryId,
    required this.associatedId,
    required this.categoryId,
  });
}
