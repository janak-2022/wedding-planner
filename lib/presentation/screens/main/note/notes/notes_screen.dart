import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';

class NotesScreen extends StatefulWidget {
  const NotesScreen({super.key});

  @override
  State<NotesScreen> createState() => _NotesScreenState();
}

class _NotesScreenState extends State<NotesScreen> {
  @override
  void initState() {
    super.initState();
    context.read<NotesCubit>().init(context);
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<NotesCubit>();

    return ScaffoldWidget(
      appBar: AppBarWidget(title: context.strings.notes),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        heroTag: context.strings.notes,
        onPressed: () => cubit.onCreateNote(context, null),
      ),
      body: BlocBuilder<NotesCubit, NotesState>(
        buildWhen: (_, state) => state.maybeWhen(
          refresh: () => false,
          orElse: () => true,
        ),
        builder: (context, state) {
          return state.maybeWhen(
            loading: () => Center(child: LoadingWidget()),
            success: (items) {
              if (items.isEmpty) {
                return Center(
                  child: NoDataFoundWidget(
                    image: AppImages.imgNoEventData,
                    title: context.strings.noNotesTitle,
                    description: context.strings.noNotesMessage,
                  ),
                );
              } else {
                return _NotesListWidget(items: items);
              }
            },
            failed: (message) => Center(
              child: FirstPageErrorWidget(
                message: context.strings.noNotesDescription,
                onRetry: () => cubit.init(context),
              ),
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

  final List<Note> items;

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
            onTap: () => cubit.onCreateNote(context, item),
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
                  SizedBox(height: 6),
                  Text(
                    '${context.strings.updatedOn} ${item.updatedAt?.toDateTime()}',
                    style: context.textStyles.textStyle16.copyWith(
                      color: AppColors.cTextLight,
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
