import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';

class TicketsScreen extends StatelessWidget {
  const TicketsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<TicketsCubit>();

    return ScaffoldWidget(
      backgroundColor: AppColors.cTabBackground,
      appBar: AppBarWidget(title: context.strings.myTickets),
      body: RefreshIndicator(
        onRefresh: () async => await cubit.refresh(),
        child: ListView.separated(
          itemCount: cubit.tickets.length,
          padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
          itemBuilder: (BuildContext context, int index) {
            return _TicketItemWidget(
              ticketId: cubit.tickets[index].id,
              subject: cubit.tickets[index].subject,
              status: cubit.tickets[index].status,
              date: cubit.tickets[index].date,
            );
          },
          separatorBuilder: (BuildContext context, int index) {
            return SizedBox(height: 10);
          },
        ),
      ),
    );
  }
}

class _TicketItemWidget extends StatelessWidget {
  const _TicketItemWidget({
    required this.ticketId,
    required this.subject,
    required this.status,
    required this.date,
  });

  final String ticketId;
  final String subject;
  final TicketStatus status;
  final String date;

  @override
  Widget build(BuildContext context) {
    return ContainerWidget(
      background: Colors.white,
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${context.strings.ticketId}: #$ticketId',
                style: context.textStyles.textStyle12.copyWith(
                  fontWeight: FontWeight.w500,
                  color: AppColors.cTextLight,
                ),
              ),
              SizedBox(height: 15),
              Text(
                date,
                style: context.textStyles.textStyle12.copyWith(
                  fontWeight: FontWeight.w500,
                  color: AppColors.cTextLight,
                ),
              ),
            ],
          ),
          SizedBox(height: 10),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  subject,
                  style: context.textStyles.textStyle16.copyWith(
                    fontWeight: FontWeight.w700,
                    color: AppColors.cTextDark,
                  ),
                ),
              ),
              SizedBox(width: 15),
              ContainerWidget(
                background: status.getBgColor(),
                borderRadius: BorderRadius.circular(20),
                padding: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                child: Text(
                  status.localizedValue(context),
                  style: context.textStyles.textStyle12.copyWith(
                    fontWeight: FontWeight.w500,
                    color: status.getTextColor(),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
