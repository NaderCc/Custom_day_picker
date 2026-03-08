import 'package:custom_carousal/data/date.dart';
import 'package:custom_carousal/usecase/clendar_generator.dart';
import 'package:custom_carousal/widgets/day_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart' show SizeExtension;

class CustomDayPicker extends StatefulWidget {
  final double itemWidth = 84.w;
  @override
  _CustomDayPickerState createState() => _CustomDayPickerState();
}

class _CustomDayPickerState extends State<CustomDayPicker> {
  final ScrollController _scrollController = ScrollController();
  int _selectedIndex = 0;

  final List<DayModel> _daysList = ClendarGenerator.generateDays(31);

  void _updateSelectedIndexOnScroll() {
    int newIndex = (_scrollController.offset / widget.itemWidth).round();
    if (newIndex >= 0 && newIndex < _daysList.length) {
      if (_selectedIndex != newIndex) {
        setState(() {
          _selectedIndex = newIndex;
        });
      }
    }
  }

  void _onDaySelected(int index) {
    setState(() {
      _selectedIndex = index;
    });
    double targetOffset = index * widget.itemWidth;
    _scrollController.animateTo(
      targetOffset,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: NotificationListener<ScrollNotification>(
        onNotification: (notification) {
          if (notification is ScrollEndNotification) {
            _updateSelectedIndexOnScroll();
            double itemWidth = 84.w;
            double targetOffset = _selectedIndex * itemWidth;

            _scrollController.animateTo(
              targetOffset,
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeOut,
            );
          }
          return true;
        },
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
      ),
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }
}
