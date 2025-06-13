import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

class GuestSearchScreen extends StatefulWidget {
  const GuestSearchScreen({super.key});

  @override
  State<GuestSearchScreen> createState() => _GuestSearchScreenState();
}

class _GuestSearchScreenState extends State<GuestSearchScreen> {
  @override
  void initState() {
    super.initState();
    context.read<GuestSearchCubit>().init();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<GuestSearchCubit>();

    return Scaffold(
      appBar: AppBar(
        surfaceTintColor: Colors.transparent,
        titleSpacing: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new_rounded),
          style: IconButton.styleFrom(minimumSize: Size(40, 40)),
          onPressed: context.pop,
        ),
        title: Padding(
          padding: const EdgeInsets.only(right: 20),
          child: SearchInputWidget(
            hintText: context.strings.guestSearchHint,
            onSearch: (value) => cubit.search(search: value),
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ValueListenableBuilder(
              valueListenable: cubit.resentSearch,
              builder: (context, snapshot, _) {
                return snapshot.isNotEmpty
                    ? Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: ResentSearchWidget(
                          items: snapshot,
                          onSearch: (value) => cubit.search(search: value),
                        ),
                      )
                    : SizedBox.shrink();
              },
            ),
            _SearchListWidget(),
          ],
        ),
      ),
    );
  }
}

class _SearchListWidget extends StatelessWidget {
  const _SearchListWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<GuestSearchCubit>();

    return Container();
    /*return Expanded(
      flex: 8,
      child: ListView.builder(
        itemCount: cubit.searchHistory.value.length,
        itemBuilder: (context, index) {
          return _SearchItemWidget(
            item: cubit.searchHistory.value[index],
          );
        },
      ),
    );*/
  }
}

class _SearchItemWidget extends StatelessWidget {
  const _SearchItemWidget({required this.item});

  final Guest item;

  @override
  Widget build(BuildContext context) {
    return ContainerWidget(
      child: Row(
        children: [
          Text(
            item.fullName,
            style: context.textStyles.textStyle14.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          Text(
            item.status?.when(
                  toInvite: () => context.strings.toInvite,
                  invited: () => context.strings.invited,
                  declined: () => context.strings.declined,
                  attending: () => context.strings.attending,
                ) ??
                '',
            style: context.textStyles.textStyle14.copyWith(),
          ),
        ],
      ),
    );
  }
}
