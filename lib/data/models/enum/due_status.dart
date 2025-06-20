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
