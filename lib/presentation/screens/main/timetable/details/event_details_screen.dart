import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class EventDetailsScreen extends StatelessWidget {
  const EventDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ScaffoldWidget(
      appBar: AppBarWidget(title: context.strings.timetable),
      body: SingleChildScrollView(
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
            EventActivityCardWidget(
              icon: Icons.face,
              title: 'Bridal Hair & Makeup',
              date: 'Thursday, 5:00 AM-6:00 AM',
              description:
                  'Planning bridal hair and makeup is a crucial part of preparing for a wedding. Here are steps and considerations to ensure that the bride looks her best on her big day',
              hasReadMore: true,
              isExpanded: false,
            ),
            const SizedBox(height: 16),
            EventActivityCardWidget(
              icon: Icons.camera_alt,
              title: 'Photographer',
              date: 'Thursday, 6:00 AM-7:00 AM',
              description: 'Add a Notes...',
              hasReadMore: false,
              isExpanded: false,
            ),
            const SizedBox(height: 24),
            TextButton(
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Theme.of(context).primaryColor),
                    ),
                    child: Icon(
                      Icons.add,
                      size: 16,
                      color: Theme.of(context).primaryColor,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    'Add New Activity',
                    style: context.textStyles.textStyle16.copyWith(
                      color: Theme.of(context).primaryColor,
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
    );
  }
}
