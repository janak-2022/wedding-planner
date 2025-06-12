import 'package:perfect_wedding_planner/index.dart';

abstract interface class ImportExportRepository {
  const ImportExportRepository();

  ResultFuture<BaseResponse> export(ExportParams params);
}
