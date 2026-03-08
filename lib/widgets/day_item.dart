import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
class ItemDetails
{
  final String number;
  final String name;
  final bool isSelected ;
  final VoidCallback onTap;
  const ItemDetails({
    required this.number,
    required this.name,
    required this.isSelected,
    required this.onTap
  });
}

class DayItem extends StatelessWidget {
  // change into model
  final ItemDetails itemDetails;
  const DayItem({
    super.key,
    required this.itemDetails,
});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: itemDetails.onTap,
      child: AnimatedContainer(
          duration: const Duration( milliseconds: 300),
          width: 84.w,
          height: 86.h,
          margin: EdgeInsets.symmetric(vertical: 12.h),
          decoration: BoxDecoration(
            color: itemDetails.isSelected
                ? const Color(0xFFD3D3D3).withOpacity(0.1)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(15.r),
            border: itemDetails.isSelected
                ? Border.all(color: Colors.white.withOpacity(0.1), width: 1)
                : null,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Flexible(
                child: FittedBox(
                  child: Text(
                    itemDetails.number,
                    style: TextStyle(
                      fontSize: 24.sp,
                      fontWeight: FontWeight.bold,
                      color: itemDetails.isSelected ? const Color(0xFF00A3FF) : Colors.white
                    ),
                  ),
                ),
              ),
              4.verticalSpace,
              Text(
                itemDetails.name,
                style: TextStyle(
                  fontSize: 14.sp,
                  color: itemDetails.isSelected ? const Color(0xFF00A3FF) : Colors.white60,
                ),
              ),
            ],
          ),

      )
    );
  }
}
