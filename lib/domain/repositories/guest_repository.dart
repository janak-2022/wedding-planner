import 'package:perfect_wedding_planner/index.dart';

abstract interface class GuestRepository {
  const GuestRepository();

  ResultFuture<GenericResponse<List<GuestGroup>>> getGuests(
    PaginationParams params,
  );

  ResultFuture<GenericResponse<Guest>> createGuest(GuestParams params);

  ResultFuture<GenericResponse<Guest>> updateGuest(GuestParams params);

  ResultFuture<BaseResponse> deleteGuest(String params);

  ResultFuture<GenericResponse<Guest>> getGuestDetails(String params);

  ResultFuture<GenericResponse<GuestAnalytics>> getGuestAnalytics();

  ResultFuture<BaseResponse> moveGuests(MoveDeleteParams params);

  ResultFuture<BaseResponse> deleteGuests(MoveDeleteParams params);
}
