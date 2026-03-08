
enum WeekDayName
{
  Mon,
  Tue,
  Wed,
  Thu,
  Fri,
  Sat,
  Sun
}

class DayModel {
  final String number; // make name more logic
  final String name;

  DayModel({
    required this.name,
    required this.number,
});
}