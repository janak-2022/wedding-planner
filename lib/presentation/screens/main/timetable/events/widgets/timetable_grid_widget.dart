import 'package:flutter/material.dart';

import 'ceremony_card_widget.dart';

class TimetableGridWidget extends StatelessWidget {
  const TimetableGridWidget({
    super.key,
    required this.events,
    this.onEventTap,
  });

  final List<TimetableEventData> events;
  final void Function(TimetableEventData)? onEventTap;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: EdgeInsets.all(20),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        childAspectRatio: 0.80, // Adjust this to control card height
      ),
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemCount: events.length,
      itemBuilder: (context, index) {
        final event = events[index];
        return CeremonyCardWidget(
          title: event.title,
          description: event.description,
          imageUrl: event.imageUrl,
          onTap: () => onEventTap?.call(event),
        );
      },
    );
  }
}

// Simple data class for timetable events
class TimetableEventData {
  final String id;
  final String title;
  final String description;
  final String imageUrl;

  const TimetableEventData({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
  });
}
