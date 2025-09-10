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

  ResultFuture<GuestAnalytics> getAnalytics();

  ResultFuture<BaseResponse> moveGuests(MoveDeleteParams params);

  ResultFuture<BaseResponse> deleteGuests(MoveDeleteParams params);

  ResultFuture<BaseResponse> resetGuests();

  ResultFuture<PaginationData<Guest>> searchGuest(PaginationParams params);

  ResultFuture<GiftResponse?> getGifts();
}
