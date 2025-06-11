import 'package:perfect_wedding_planner/index.dart';

abstract interface class ChecklistRepository {
  const ChecklistRepository();

  ResultFuture<BaseResponse> createChecklist(ChecklistParams params);

  ResultFuture<Checklist> getChecklist();
}
