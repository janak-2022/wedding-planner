import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';

class TicketsScreen extends StatefulWidget {
  const TicketsScreen({super.key});

  @override
  State<TicketsScreen> createState() => _TicketsScreenState();
}

class _TicketsScreenState extends State<TicketsScreen> {
  @override
  void initState() {
    super.initState();
    context.read<TicketsCubit>().init();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<TicketsCubit>();

    return ScaffoldWidget(
      backgroundColor: AppColors.cTabBackground,
      appBar: AppBarWidget(title: context.strings.myTickets),
      body: BlocBuilder<TicketsCubit, TicketsState>(
        builder: (context, state) {
          return state.maybeWhen(
            loading: () => Center(child: LoadingWidget()),
            failed: (message) => Center(
              child: FirstPageErrorWidget(
                message: context.strings.erTicketsMessage,
                onRetry: () => cubit.init(),
              ),
            ),
            success: (items) => RefreshIndicator(
              onRefresh: () async => await cubit.refresh(),
              child: ListView.separated(
                itemCount: items.length,
                padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
                itemBuilder: (BuildContext context, int index) {
                  return _TicketItemWidget(item: items[index]);
                },
                separatorBuilder: (BuildContext context, int index) {
                  return SizedBox(height: 10);
                },
              ),
            ),
            orElse: () => SizedBox.shrink(),
          );
        },
      ),
    );
  }
}

class _TicketItemWidget extends StatelessWidget {
  const _TicketItemWidget({required this.item});

  final Ticket item;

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
                '${context.strings.ticketId}: #${item.ticket}',
                style: context.textStyles.textStyle12.copyWith(
                  fontWeight: FontWeight.w500,
                  color: AppColors.cTextLight,
                ),
              ),
              SizedBox(height: 15),
              Text(
                (item.updatedAt ?? DateTime.now()).todMMMYyyy(),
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
                  item.subject,
                  style: context.textStyles.textStyle16.copyWith(
                    fontWeight: FontWeight.w700,
                    color: AppColors.cTextDark,
                  ),
                ),
              ),
              SizedBox(width: 15),
              ContainerWidget(
                background: item.status.getBgColor(),
                borderRadius: BorderRadius.circular(14),
                padding: EdgeInsets.symmetric(vertical: 4, horizontal: 16),
                child: Text(
                  item.status.localizedValue(context),
                  style: context.textStyles.textStyle12.copyWith(
                    fontWeight: FontWeight.w500,
                    color: item.status.getTextColor(),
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
