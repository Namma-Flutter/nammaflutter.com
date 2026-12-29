class EventItem {
  final String title;
  final String venue;
  final String? link;
  final String? description;

  // Calendar dates and optional 24-hour times are in India Standard Time.
  final String day;
  final String? start;
  final String? end;

  const EventItem({
    required this.title,
    required this.day,
    required this.venue,
    this.start,
    this.end,
    this.link,
    this.description,
  }) : assert((start == null) == (end == null));

  int get year => int.parse(day.substring(0, 4));

  String get date {
    const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    final d = DateTime.parse('${day}T00:00Z');
    return '${d.day} ${months[d.month - 1]} $year';
  }

  DateTime get endsAt => DateTime.parse('${day}T${end ?? '24:00'}+05:30');
}

({List<EventItem> upcoming, List<EventItem> past}) calendarAt(DateTime now) {
  final upcoming = <EventItem>[];
  final past = <EventItem>[];
  for (final event in events) {
    (event.endsAt.isAfter(now) ? upcoming : past).add(event);
  }
  int compare(EventItem a, EventItem b) => '${a.day}T${a.start ?? ''}'.compareTo('${b.day}T${b.start ?? ''}');
  upcoming.sort(compare);
  past.sort((a, b) => compare(b, a));
  return (upcoming: upcoming, past: past);
}

const events = <EventItem>[
  EventItem(
    title: 'NammaChennai NammaFlutter',
    day: '2027-01-09',
    start: '09:00',
    end: '12:30',
    venue: 'Talentship - TSI Technologies Private Limited, Chennai',
    link: 'https://luma.com/dlrnljzx',
  ),
  EventItem(
    title: 'Flutter South India 2026',
    day: '2026-10-10',
    venue: 'SRM IST Ramapuram, Chennai',
    link: 'https://southindia.nammaflutter.com/',
  ),
  EventItem(
    title: 'Namma Bangalore - Flutter South India Roadshow',
    day: '2026-07-11',
    venue: 'UST, Bangalore',
    link: 'https://luma.com/04zoz5ie',
  ),
  EventItem(
    title: 'NammaFlutter x Flutter Kozhikode',
    day: '2026-06-06',
    venue: 'Kozhikode, Kerala',
  ),
  EventItem(
    title: 'Panju Anniversary (2nd Year Cotton Anniversary)',
    day: '2026-05-09',
    venue: 'Comcast India Engineering Center, Chennai',
    link: 'https://luma.com/6tzjxenl',
  ),
  EventItem(
    title: 'FOSS United Coimbatore X Namma Flutter Meetup',
    day: '2026-03-28',
    venue: 'iamneo.ai, Coimbatore',
    link: 'https://fossunited.org/c/coimbatore/mar-26',
  ),
  EventItem(
    title: 'Oru Pudi ?',
    day: '2026-01-31',
    venue: 'Ocean Academy, Puducherry',
    link: 'https://luma.com/4tmk72lu',
  ),
  EventItem(
    title: 'Flutter Devcon',
    day: '2025-12-20',
    venue: 'PayPal India Development Center',
    link: 'https://luma.com/l2jkniyz',
  ),
  EventItem(
    title: 'Indie App Development with Flutter',
    day: '2025-09-20',
    venue: 'Sciflare Technologies',
    link: 'https://luma.com/1btwdsla',
  ),
  EventItem(
    title: 'FOSS X Namma Flutter Madurai Meetup',
    day: '2025-08-23',
    venue: 'Dot Com Infoway',
    link: 'https://luma.com/pw5sh8wn',
  ),
  EventItem(
    title: 'July Meetup (Singapengal in Flutter)',
    day: '2025-07-26',
    venue: 'Mako IT Lab',
    link: 'https://luma.com/pe978u26',
  ),
  EventItem(
    title: 'June Meetup',
    day: '2025-06-21',
    venue: 'M2P Fintech',
    link: 'https://luma.com/qoqchmc7',
  ),
  EventItem(
    title: '1st year Paper Anniversary powered by Zoho Apptics',
    day: '2025-04-26',
    venue: 'Entrans Technologies Private Limited',
    link: 'https://luma.com/8v6t725c',
  ),
  EventItem(
    title: 'Namma Flutter Annual Beginner Flutter Workshop',
    day: '2025-02-15',
    venue: 'Google Meet',
    link: 'https://luma.com/a2cdkj17',
  ),
  EventItem(
    title: 'Mini Hackathon',
    day: '2024-12-21',
    venue: 'Thiran Technologies Private Limited',
    link: 'https://luma.com/ogxhmozh',
  ),
  EventItem(
    title: 'November Meetup',
    day: '2024-11-09',
    venue: 'Ticel Bio Park Phase 2',
    link: 'https://luma.com/2ll669yb',
  ),
  EventItem(
    title: 'Namma Flutter Dev-con',
    day: '2024-09-28',
    venue: 'Freshworks',
    link: 'https://luma.com/a7vjcc49',
  ),
  EventItem(
    title: 'August Online Meetup',
    day: '2024-08-24',
    venue: 'Google Meet',
    link: 'https://luma.com/8m3jfxrl',
  ),
  EventItem(
    title: 'Namma Flutter - July Meetup',
    day: '2024-07-27',
    venue: 'Pickyourtrail Capital Towers, Teynampet, Chennai',
    link: 'https://luma.com/rzdabsla',
  ),
  EventItem(
    title: 'Code Sapiens Summer of Code X NammaFlutter',
    day: '2024-07-07',
    venue: 'Online',
    link: 'https://luma.com/e9s4hcr8',
  ),
  EventItem(
    title: 'Flutter Chennai - June Meetup',
    day: '2024-06-15',
    venue: 'Thiran Technologies Private Limited',
    link: 'https://luma.com/41thv62w',
  ),
  EventItem(
    title: 'Flutter Beginner Session',
    day: '2024-04-30',
    venue: 'Google Meet',
    link: 'https://luma.com/976k7us4',
  ),
  EventItem(
    title: 'Flutter Introduction Session',
    day: '2024-03-10',
    venue: 'Google Meet',
    link: 'https://luma.com/t7f6ggml',
  ),
];
