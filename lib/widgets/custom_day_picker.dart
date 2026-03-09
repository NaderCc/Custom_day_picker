import 'package:custom_carousal/data/date.dart';
import 'package:custom_carousal/usecase/clendar_generator.dart';
import 'package:custom_carousal/widgets/day_item.dart';
import 'package:custom_carousal/widgets/day_picker_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart' ;

class CustomDayPicker extends StatelessWidget {
  final double itemWidth = 84.w;
  final ScrollController _scrollController = ScrollController();
  final List<DayModel> _daysList = ClendarGenerator.generateDays(31);

  @override
  Widget build(BuildContext context) {
    return BlocListener<DayPickerCubit, int>(
      listener: (context, state) {
        _scrollController.animateTo(
          state * itemWidth,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );
      },
      child: NotificationListener<ScrollNotification>(
        onNotification: (notification) {
          if (notification is ScrollEndNotification) {
            // حسبة الاندكس الأقرب
            int newIndex = (_scrollController.offset / itemWidth).round();
            context.read<DayPickerCubit>().updateIndex(newIndex);
          }
          return true;
        },
        child: SingleChildScrollView(
          controller: _scrollController,
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          child: Row(
            children: [
              SizedBox(width: 12.w),
              BlocBuilder<DayPickerCubit, int>(
                builder: (context, selectedIndex) {
                  return Container(
                    padding: EdgeInsets.symmetric(vertical: 12.h),
                    decoration: BoxDecoration(
                      color: const Color(0xFF0D1117),
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                    child: Row(
                      children: List.generate(_daysList.length, (index) {
                        return DayItem(
                          itemDetails: ItemDetails(
                            number: _daysList[index].number,
                            name: _daysList[index].name,
                            isSelected: selectedIndex == index,
                            onTap: () => context.read<DayPickerCubit>().updateIndex(index),
                          ),
                        );
                      }),
                    ),
                  );
                },
              ),
              SizedBox(width: MediaQuery.of(context).size.width - 84.w - 24.w),
            ],
          ),
        ),
      ),
    );
  }

}
