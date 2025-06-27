enum Rating {
  none,
  veryPoor,
  poor,
  average,
  good,
  excellent;

  T when<T>({
    required T Function() none,
    required T Function() veryPoor,
    required T Function() poor,
    required T Function() average,
    required T Function() good,
    required T Function() excellent,
  }) {
    switch (this) {
      case Rating.none:
        return none();
      case Rating.veryPoor:
        return veryPoor();
      case Rating.poor:
        return poor();
      case Rating.average:
        return average();
      case Rating.good:
        return good();
      case Rating.excellent:
        return excellent();
    }
  }
}

Rating ratingFromJson(dynamic value) {
  switch (value) {
    case 1:
      return Rating.veryPoor;
    case 2:
      return Rating.poor;
    case 3:
      return Rating.average;
    case 4:
      return Rating.good;
    case 5:
      return Rating.excellent;
    case 0:
    default:
      return Rating.none;
  }
}

int ratingToJson(Rating rating) {
  switch (rating) {
    case Rating.none:
      return 0;
    case Rating.veryPoor:
      return 1;
    case Rating.poor:
      return 2;
    case Rating.average:
      return 3;
    case Rating.good:
      return 4;
    case Rating.excellent:
      return 5;
  }
}
