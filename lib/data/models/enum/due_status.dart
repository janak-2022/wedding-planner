enum DueStatus {
  overdue,
  dueThisMonth;

  T when<T>({
    required T Function() overdue,
    required T Function() dueThisMonth,
  }) {
    switch (this) {
      case DueStatus.overdue:
        return overdue();
      case DueStatus.dueThisMonth:
        return dueThisMonth();
    }
  }
}
