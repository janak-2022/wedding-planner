import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';

class TipsScreen extends StatefulWidget {
  const TipsScreen({super.key});

  @override
  State<TipsScreen> createState() => _TipsScreenState();
}

class _TipsScreenState extends State<TipsScreen> {
  @override
  void initState() {
    super.initState();
    context.read<TipsCubit>().init(context);
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<TipsCubit>();

    return ScaffoldWidget(
      appBar: AppBarWidget(title: context.strings.usefulInformation),
      body: BlocBuilder<TipsCubit, TipsState>(
        buildWhen: (_, state) => state.maybeWhen(
          refresh: () => false,
          orElse: () => true,
        ),
        builder: (context, state) {
          return state.maybeWhen(
            loading: () => Center(child: LoadingWidget()),
            success: () => ValueListenableBuilder(
              valueListenable: cubit.items,
              builder: (context, snapshot, _) {
                return _NotesListWidget(items: snapshot);
              },
            ),
            orElse: () => SizedBox.shrink(),
          );
        },
      ),
    );
  }
}

class _NotesListWidget extends StatelessWidget {
  const _NotesListWidget({required this.items});

  final List<Blog> items;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<NotesCubit>();

    return RefreshIndicator(
      onRefresh: () async => await cubit.refresh(),
      child: ListView.separated(
        itemCount: items.length,
        separatorBuilder: (_, _) => Divider(height: 20),
        padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
        itemBuilder: (context, index) {
          final item = items[index];

          return InkWell(
            splashColor: Colors.transparent,
            onTap: () {},
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 5),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${context.strings.note} ${index + 1}',
                    style: context.textStyles.textStyle16.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
