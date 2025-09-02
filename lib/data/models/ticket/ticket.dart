import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'ticket.freezed.dart';
part 'ticket.g.dart';

@freezed
abstract class Ticket with _$Ticket {
  const Ticket._();

  const factory Ticket({
    @JsonKey(name: '_id') @Default('') String id,
    @Default('') String countryDialCode,
    @Default('') String email,
    @Default('') String firstName,
    @Default('') String fullName,
    @Default(true) bool isOpen,
    @Default('') String lastName,
    @Default('') String mobile,
    @Default('') String subject,
    @Default('') String ticket,
    DateTime? updatedAt,
  }) = _Ticket;

  factory Ticket.fromJson(Map<String, dynamic> json) => _$TicketFromJson(json);

  TicketStatus get status => isOpen ? TicketStatus.open : TicketStatus.closed;
}
