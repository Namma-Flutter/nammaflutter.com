import 'package:jaspr/dom.dart' hide events;
import 'package:jaspr/jaspr.dart';

import '../components/section.dart';
import '../constants/theme.dart';
import '../data/events.dart';

@client
class Events extends StatelessComponent {
  const Events({super.key});

  @override
  Component build(BuildContext context) {
    final calendar = calendarAt(DateTime.now());
    final byYear = <int, List<EventItem>>{};
    for (final event in calendar.past) {
      (byYear[event.year] ??= []).add(event);
    }

    return Section(
      eyebrow: 'Events',
      title: 'From meetups to conferences.',
      subtitle: 'A growing calendar of Namma Flutter events, in Chennai and beyond.',
      child: .fragment([
        if (calendar.upcoming.isNotEmpty) ...[
          h3(classes: 'events-group-heading', [.text('Upcoming')]),
          div(classes: 'events-list', [
            for (final e in calendar.upcoming) _eventCard(e, upcoming: true),
          ]),
        ],
        for (final group in byYear.entries) ...[
          h3(classes: 'events-group-heading events-group-heading-past', [.text('Past Events · ${group.key}')]),
          div(classes: 'events-list event-timeline', [
            for (final e in group.value) _eventCard(e, upcoming: false),
          ]),
        ],
      ]),
    );
  }

  static Component _eventCard(EventItem e, {required bool upcoming}) {
    final content = <Component>[
      div(classes: 'event-date', [
        .text(e.date),
        if (e.start != null) div([.text('${e.start} to ${e.end} IST')]),
      ]),
      div(classes: 'event-info', [
        h4(classes: 'event-title', [.text(e.title)]),
        p(classes: 'event-venue', [.text(e.venue)]),
        if (e.description != null) p(classes: 'event-desc', [.text(e.description!)]),
        if (upcoming && e.link != null) span(classes: 'event-register', [.text('Register')]),
      ]),
    ];
    final link = e.link;
    if (link == null) return div(classes: 'event-card', content);
    return a(href: link, classes: 'event-card', content);
  }

  @css
  static List<StyleRule> get styles => [
    css('.events-group-heading').styles(
      margin: .only(bottom: 16.px, top: 40.px),
      color: textColor,
      fontSize: 1.25.rem,
      fontWeight: .w700,
    ),
    css('.events-group-heading-past').styles(color: mutedTextColor),
    css('.events-list').styles(display: .flex, flexDirection: .column, gap: .all(16.px)),
    css('.event-card').styles(
      display: .flex,
      padding: .all(24.px),
      border: .all(style: BorderStyle.solid, color: borderColor, width: 1.px),
      radius: .all(.circular(12.px)),
      flexDirection: .row,
      alignItems: .start,
      gap: .all(24.px),
      backgroundColor: surfaceColor,
    ),
    css('.event-date').styles(
      minWidth: 132.px,
      padding: .only(top: 2.px),
      color: primaryColor,
      fontSize: 0.9.rem,
      fontWeight: .w600,
    ),
    css('.event-info').styles(display: .flex, flexDirection: .column, gap: .all(6.px), flex: .grow(1)),
    css('.event-timeline').styles(
      padding: .only(left: 20.px),
      border: .only(
        left: BorderSide.solid(color: borderColor, width: 2.px),
      ),
    ),
    css('.event-title').styles(color: textColor, fontSize: 1.05.rem, fontWeight: .w700),
    css('a.event-card').styles(textDecoration: TextDecoration(line: .none)),
    css('.event-register').styles(color: primaryColor, fontWeight: .w600),
    css('a.event-card:is(:hover, :focus-visible) .event-title').styles(
      color: primaryColor,
      textDecoration: TextDecoration(line: .underline),
    ),
    css('.event-venue').styles(color: mutedTextColor, fontSize: 0.9.rem),
    css('.event-desc').styles(color: mutedTextColor, fontSize: 0.9.rem),
    css.media(MediaQuery.screen(maxWidth: 600.px), [
      css('.event-card').styles(flexDirection: .column),
    ]),
  ];
}
