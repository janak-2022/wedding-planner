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
  partial,
  fullPayment;

  T when<T>({
    required T Function() noPayment,
    required T Function() partial,
    required T Function() fullPayment,
  }) {
    switch (this) {
      case PaymentType.noPayment:
        return noPayment();
      case PaymentType.partial:
        return partial();
      case PaymentType.fullPayment:
        return fullPayment();
    }
  }
}