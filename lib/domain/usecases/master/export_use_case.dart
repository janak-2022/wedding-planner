import 'package:perfect_wedding_planner/index.dart';

class ExportUC extends UseCaseWithParams<Export, ExportParams> {
  const ExportUC(this._repository);

  final MasterRepository _repository;

  @override
  ResultFuture<Export> call(ExportParams params) => _repository.export(params);
}
