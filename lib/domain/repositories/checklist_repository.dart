import 'package:perfect_wedding_planner/index.dart';

abstract interface class ChecklistRepository {
  const ChecklistRepository();

  ResultFuture<List<ChecklistGroup>> getChecklists(PaginationParams params);

  ResultFuture<GenericResponse<Checklist>> createChecklist(
    ChecklistParams params,
  );

  ResultFuture<GenericResponse<Checklist>> getChecklistDetails(String params);
}
