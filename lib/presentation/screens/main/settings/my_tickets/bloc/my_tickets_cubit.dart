import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'my_tickets_cubit.freezed.dart';
part 'my_tickets_state.dart';

class MyTicketsCubit extends Cubit<MyTicketsState> {
  MyTicketsCubit() : super(const MyTicketsState.initial());

  var tickets = <Ticket>[
    Ticket(id: '123456', subject: 'Lorem ipsum Dummy text', status: TicketStatus.open, date: '28 Aug, 2025'),
    Ticket(id: '123456', subject: 'Lorem ipsum Dummy text', status: TicketStatus.closed, date: '28 Aug, 2025'),
    Ticket(id: '123456', subject: 'Lorem ipsum Dummy text', status: TicketStatus.pending, date: '28 Aug, 2025'),
  ];
}

class Ticket {
  final String id;
  final String subject;
  final TicketStatus status;
  final String date;

  Ticket({
    required this.id,
    required this.subject,
    required this.status,
    required this.date,
  });
}