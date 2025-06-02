import 'package:perfect_wedding_planner/index.dart';

abstract interface class GuestRepository {
  const GuestRepository();

  ResultFuture<GenericResponse<List<Guest>>> getGuests(PaginationParams params);

  ResultFuture<GenericResponse<String>> createTable(GuestParams params);
}
