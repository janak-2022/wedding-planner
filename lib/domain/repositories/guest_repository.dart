import 'package:perfect_wedding_planner/index.dart';

abstract interface class GuestRepository {
  const GuestRepository();

  ResultFuture<GenericResponse<Guest>> createTable(Guest params);
}
