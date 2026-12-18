/// Academic background shown in the Education section.
class Education {
  const Education({
    required this.institution,
    required this.program,
    required this.status,
    required this.period,
    required this.location,
    required this.subjects,
    this.note,
  });

  final String institution;
  final String program;
  final String status;
  final String period;
  final String location;
  final List<String> subjects;
  final String? note;
}
