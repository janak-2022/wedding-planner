import 'package:perfect_wedding_planner/index.dart';

abstract interface class ImportExportRepository {
  const ImportExportRepository();

  ResultFuture<GenericResponse<Export>> export(ExportParams params);
}
