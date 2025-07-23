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
      body: Container(),
    );
  }
}
