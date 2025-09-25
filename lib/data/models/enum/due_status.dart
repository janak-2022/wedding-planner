enum DueStatus {
  overDue,
  dueThisMonth;

  T when<T>({
    required T Function() overDue,
    required T Function() dueThisMonth,
  }) {
    switch (this) {
      case DueStatus.overDue:
        return overDue();
      case DueStatus.dueThisMonth:
        return dueThisMonth();
    }
  }
}

enum PaymentType {
  noPayment,
  partialPayment,
  fullPayment;

  T when<T>({
    required T Function() noPayment,
    required T Function() partialPayment,
    required T Function() fullPayment,
  }) {
    switch (this) {
      case PaymentType.noPayment:
        return noPayment();
      case PaymentType.partialPayment:
        return partialPayment();
      case PaymentType.fullPayment:
        return fullPayment();
    }
  }
}