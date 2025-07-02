import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

class EventDetailsScreen extends StatefulWidget {
  const EventDetailsScreen({super.key});

  @override
  State<EventDetailsScreen> createState() => _EventDetailsScreenState();
}

class _EventDetailsScreenState extends State<EventDetailsScreen> {
  late ScrollController _scrollController;
  bool _isScrolled = false;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    // Check if the app bar is fully collapsed (scrolled past the expanded height)
    final isScrolled = _scrollController.hasClients &&
        _scrollController.offset >= (250.0 - kToolbarHeight);

    if (isScrolled != _isScrolled) {
      setState(() {
        _isScrolled = isScrolled;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<EventDetailsCubit>();

    return ScaffoldWidget(
        body: CustomScrollView(
          controller: _scrollController,
          slivers: [
            SliverAppBar(
              surfaceTintColor: Colors.white,
              expandedHeight: 250.0,
              floating: false,
              pinned: true,
              title: Text(context.strings.timetable),
              titleTextStyle: context.textStyles.textStyle24.copyWith(
                fontWeight: FontWeight.w600,
                color: _isScrolled ? AppColors.cTextDark : Colors.white,
              ),
              leading: IconButton(
                icon: Icon(Icons.arrow_back_ios_new_rounded),
                color: _isScrolled ? AppColors.cTextDark : Colors.white,
                style: IconButton.styleFrom(minimumSize: Size(40, 40)),
                onPressed: context.pop,
              ),
              flexibleSpace: FlexibleSpaceBar(
                background: Image.network(
                  // Replace with your image URL or Asset image
                  'https://images.unsplash.com/photo-1519741497674-611481863552?w=400',
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    EventHeaderWidget(
                      title: 'Music Ceremony',
                      date: '18 Nov 2023, 5:00 AM-6:00 AM',
                      description:
                      'Organizing a music ceremony can be a wonderful event, whether it\'s a small private gathering or a large public event. Here are some essential steps and considerations to help you plan a successful music ceremony',
                    ),
                    const SizedBox(height: 24),
                    ListView.builder(
                      itemCount: cubit.eventActivityList.length,
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemBuilder: (_, index) {
                        return EventActivityCardWidget(
                          title: cubit.eventActivityList[index].title,
                          date: cubit.eventActivityList[index].date,
                          description: cubit.eventActivityList[index]
                              .description,
                          initiallyExpanded: true,
                        );
                      },
                    ),
                    const SizedBox(height: 24),
                    TextButton(
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(color: Theme
                                  .of(context)
                                  .primaryColor),
                            ),
                            child: Icon(
                              Icons.add,
                              size: 16,
                              color: Theme
                                  .of(context)
                                  .primaryColor,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Text(
                            context.strings.addNewActivity,
                            style: context.textStyles.textStyle16.copyWith(
                              color: Theme
                                  .of(context)
                                  .primaryColor,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                      onPressed: () {},
                    ),
                    const SizedBox(height: 100), // Bottom padding for scroll
                  ],
                ),
              ),
            )
          ],
        )
    );
  }
}
