import 'package:perfect_wedding_planner/index.dart';

class ExportUC
    extends UseCaseWithParams<GenericResponse<Export>, ExportParams> {
  const ExportUC(this._repository);

  final ImportExportRepository _repository;

  @override
  ResultFuture<GenericResponse<Export>> call(ExportParams params) =>
      _repository.export(params);
}
