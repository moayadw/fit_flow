/// Training days per week offered during onboarding.
enum WeeklyAvailability {
  two('2 Days'),
  three('3 Days'),
  four('4 Days'),
  fivePlus('5+ Days');

  const WeeklyAvailability(this.label);

  final String label;
}
