import 'package:perfect_wedding_planner/index.dart';

class ExportUC extends UseCaseWithParams<BaseResponse, ExportParams> {
  const ExportUC(this._repository);

  final ImportExportRepository _repository;

  @override
  ResultFuture<BaseResponse> call(ExportParams params) =>
      _repository.export(params);
}
