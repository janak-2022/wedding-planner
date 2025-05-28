part of 'add_guest_cubit.dart';

@freezed
class AddGuestState with _$AddGuestState {
 const factory AddGuestState.initial() = _Initial;

 const factory AddGuestState.tableRefresh() = _TableRefreshing;

 const factory AddGuestState.tableLoading() = _TableLoading;

 const factory AddGuestState.tableSuccess(List<DropDown> response) = _TableSuccess;

 const factory AddGuestState.tableFailed(String message) = _TableFailed;
}
