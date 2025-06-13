import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';

class GuestSearchScreen extends StatelessWidget {
  const GuestSearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const _GuestSearchWidget()),
      body: Column(
        children: [const _ResentSearchWidget(), _SearchListWidget()],
      ),
    );
  }
}

class _GuestSearchWidget extends StatelessWidget {
  const _GuestSearchWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<GuestSearchCubit>();

    return InputTextWidget(
      controller: cubit.search,
      onChanged: (value) {
        cubit.guestSearch();
      },
      hintText: context.strings.search,
      prefixIcon: Icon(Icons.search),
      textInputAction: TextInputAction.next,
    );
  }
}

class _SearchListWidget extends StatelessWidget {
  const _SearchListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<GuestSearchCubit>();

    return Expanded(
      flex: 8,
      child: ListView.builder(
        itemCount: cubit.searchHistory.value.length,
        itemBuilder: (context, index) {
          return _SearchItemWidget(
            searchData: cubit.searchHistory.value[index],
          );
        },
      ),
    );
  }
}

class _SearchItemWidget extends StatelessWidget {
  const _SearchItemWidget({required this.searchData});

  final SearchData searchData;
  @override
  Widget build(BuildContext context) {
    return ContainerWidget(
      child: Row(
        children: [
          Text(
            searchData.fullName,
            style: context.textStyles.textStyle14.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          Text(
            searchData.status,
            style: context.textStyles.textStyle14.copyWith(),
          ),
        ],
      ),
    );
  }
}

class _ResentSearchWidget extends StatelessWidget {
  const _ResentSearchWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100,
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text(
              context.strings.recentSearch,
              style: context.textStyles.textStyle16.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          _ResentSearchDataWidget(),
        ],
      ),
    );
  }
}

class _ResentSearchDataWidget extends StatelessWidget {
  const _ResentSearchDataWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<GuestSearchCubit>();
    return ValueListenableBuilder<List<SearchData>>(
      valueListenable: cubit.searchHistory,
      builder: (context, terms, _) {
        // if (terms.isEmpty) return const SizedBox.shrink();

        return Expanded(
          flex: 2,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Wrap(
              spacing: 10,
              runSpacing: 8,
              children: terms.reversed.map((term) {
                return Chip(
                  label: Text(term.fullName),
                  backgroundColor: Colors.blue.shade50,
                  labelStyle: const TextStyle(color: Colors.black87),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                );
              }).toList(),
            ),
          ),
        );
      },
    );
  }
}
