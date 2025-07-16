import 'package:perfect_wedding_planner/index.dart';

class DeleteAccountUC extends UseCaseWithoutParams<bool> {
  const DeleteAccountUC(this._repository);

  final ProfileRepository _repository;

  @override
  ResultFuture<bool> call() => _repository.deleteAccount();
}
