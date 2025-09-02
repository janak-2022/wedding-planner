import 'package:perfect_wedding_planner/index.dart';

class GetTicketsUC extends UseCaseWithoutParams<List<Ticket>> {
  const GetTicketsUC(this._repository);

  final SettingsRepository _repository;

  @override
  ResultFuture<List<Ticket>> call() => _repository.getTickets();
}
