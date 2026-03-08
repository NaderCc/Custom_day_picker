import 'package:custom_carousal/data/date.dart';

class ClendarGenerator
{
  static List<DayModel> generateDays(int count)
  {
    DateTime startDate = DateTime(2026, 1, 1);
    return List.generate(count, (index){
      DateTime currentDate = startDate.add(Duration(days : index));
      return DayModel(number: currentDate.day.toString(),
          name: WeekDayName.values[currentDate.weekday -1].name);
    });
  }
}