import 'package:custom_carousal/widgets/day_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../data/date.dart';
import '../usecase/clendar_generator.dart';

class CustomDayPicker extends StatefulWidget {
  @override
  _CustomDayPickerState createState() => _CustomDayPickerState();
}

class _CustomDayPickerState extends State<CustomDayPicker> {
  final ScrollController _scrollController = ScrollController();
  int _selectedIndex = 0;

  // Fake data -> update to model day as a class
  final List<DayModel> _daysList = ClendarGenerator.generateDays(31);

  void _onDaySelected(int index) {
    setState(() {
      _selectedIndex = index;
    });
    double targetOffset = index * 84.w;
    _scrollController.animateTo(
      targetOffset,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        controller: _scrollController,
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: 12.w),
              decoration: BoxDecoration(
                color: const Color(0xFF0D1117),
                borderRadius: BorderRadius.circular(20.r),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: List.generate(_daysList.length, (index) {
                  return DayItem(
                    itemDetails: ItemDetails(
                      number: _daysList[index].number,
                      name: _daysList[index].name,
                      isSelected: _selectedIndex == index,
                      onTap: () => _onDaySelected(index),
                    ),
                  );
                }),
              ),
            ),
            SizedBox(width: MediaQuery.of(context).size.width - 84.w - 24.w),
          ],
        ),
      ),
    );
  }
}
