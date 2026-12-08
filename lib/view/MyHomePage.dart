import 'package:app/core/colors.dart';
import 'package:app/cubit/servers/cubit/cubit_state.dart';
import 'package:app/cubit/servers/cubit/notes_cubit.dart';
import 'package:app/functions/DeleteTask.dart';
import 'package:app/functions/add_not.dart';
import 'package:app/widgets/PrimaryButton%20.dart';
import 'package:app/widgets/TaskCard.dart';
import 'package:app/widgets/bottom_Nav_Bar.dart';
import 'package:app/widgets/splash_logo.dart';
import 'package:app/widgets/splash_title.dart';
import 'package:app/widgets/task_filter_bar.dart';
import 'package:app/widgets/task_summary_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int selectedFilter = 0;
  String searchText = '';

  void addTask(BuildContext context) async {
    final title = await showAddSheet(context);

    if (title != null && context.mounted) {
      context.read<NotesCubit>().addNote(title);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => NotesCubit()..getNotes(),

      child: Scaffold(
        backgroundColor: AppColors.background,

        appBar: AppBar(
          backgroundColor: AppColors.background,
          title: const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SplashTitle(title: 'My Task'),
              SplashLogo(size: 40),
            ],
          ),
        ),

        body: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            children: [
              BlocBuilder<NotesCubit, NotesState>(
                builder: (context, state) {
                  if (state is NotesSuccess) {
                    final tasks = state.notes;

                    final done = tasks.where((t) => t.isCompleted).length;

                    return TaskSummaryCard(
                      completedCount: done,
                      totalCount: tasks.length,
                      progress: tasks.isEmpty ? 0 : done / tasks.length,
                    );
                  }

                  return const TaskSummaryCard(
                    completedCount: 0,
                    totalCount: 0,
                    progress: 0,
                  );
                },
              ),

              const SizedBox(height: 15),

              TextField(
                onChanged: (value) {
                  setState(() {
                    searchText = value.toLowerCase().trim();
                  });
                },
                decoration: InputDecoration(
                  hintText: 'Search task titles',
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              TaskFilterBar(
                selectedFilter: selectedFilter,
                onFilterChanged: (value) {
                  setState(() => selectedFilter = value);
                },
              ),

              const SizedBox(height: 16),

              Expanded(
                child: BlocBuilder<NotesCubit, NotesState>(
                  builder: (context, state) {
                    if (state is NotesLoading) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    if (state is NotesError) {
                      return Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(state.message),
                            IconButton(
                              onPressed: () {
                                context.read<NotesCubit>().getNotes();
                              },
                              icon: const Icon(Icons.refresh),
                            ),
                          ],
                        ),
                      );
                    }

                    final allTasks = (state as NotesSuccess).notes;

                    final tasks = allTasks.where((task) {
                      final search = task.title.toLowerCase().contains(
                        searchText,
                      );

                      final filter = selectedFilter == 0
                          ? true
                          : selectedFilter == 1
                          ? !task.isCompleted
                          : task.isCompleted;

                      return search && filter;
                    }).toList();

                    if (tasks.isEmpty) {
                      return Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.search_off, size: 50),
                            const SizedBox(height: 10),
                            const Text('No tasks found'),
                            const SizedBox(height: 15),
                            PrimaryButton(
                              icon: Icons.add,
                              label: 'Add',
                              onPressed: () => addTask(context),
                            ),
                          ],
                        ),
                      );
                    }

                    return ListView.builder(
                      itemCount: tasks.length,
                      itemBuilder: (context, index) {
                        final task = tasks[index];

                        return TaskCard(
                          task: task,

                          onToggle: () {
                            context.read<NotesCubit>().toggleNote(task);
                          },

                          onDelete: () {
                            DeleteTask(
                              context: context,
                              taskTitle: task.title,
                              onConfirmDelete: () => context
                                  .read<NotesCubit>()
                                  .deleteNote(task.id),
                            );
                          },
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),

        bottomNavigationBar: Builder(
          builder: (context) =>
              bottom_Nav_Bar(onPressed: () => addTask(context)),
        ),
      ),
    );
  }
}
