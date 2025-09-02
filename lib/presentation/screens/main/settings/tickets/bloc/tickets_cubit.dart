import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'tickets_cubit.freezed.dart';
part 'tickets_state.dart';

class TicketsCubit extends Cubit<TicketsState> {
  TicketsCubit(this._getTicketsUC) : super(const TicketsState.initial());

  final GetTicketsUC _getTicketsUC;

  void init() => _getTickets();

  Future<void> refresh() async => await _getTickets(refresh: true);

  Future<void> _getTickets({bool refresh = false}) async {
    emit(refresh ? TicketsState.refresh() : TicketsState.loading());
    (await _getTicketsUC()).fold(
      (error) => emit(TicketsState.failed(error.message)),
      (response) => emit(TicketsState.success(response)),
    );
  }
}