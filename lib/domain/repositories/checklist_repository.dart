import 'package:perfect_wedding_planner/index.dart';

abstract interface class ChecklistRepository {
  const ChecklistRepository();

  ResultFuture<List<ChecklistGroup>> getChecklists(PaginationParams params);

  ResultFuture<GenericResponse<Checklist>> createChecklist(
    ChecklistParams params,
  );

  ResultFuture<GenericResponse<Checklist>> updateChecklist(
    ChecklistParams params,
  );

  ResultFuture<GenericResponse<Checklist>> getChecklistDetails(String params);

  ResultFuture<BaseResponse> deleteChecklist(String params);

  ResultFuture<ChecklistAnalytics> getAnalytics(AnalyticsParams params);

  ResultFuture<BaseResponse> moveCheckLists(MoveDeleteParams params);

  ResultFuture<BaseResponse> deleteCheckLists(MoveDeleteParams params);

  ResultFuture<PaginationData<Checklist>> searchCheckList(
    PaginationParams params,
  );
}
