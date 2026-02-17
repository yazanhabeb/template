import 'package:flutter/material.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';
import 'package:app_name/core/theme/app_colors.dart';
import '../models/camera_models.dart';

class FilterSelectorWidget extends StatefulWidget {
  final Function(CameraFilter) onFilterSelected;
  final List<CameraFilter> filters;

  const FilterSelectorWidget({
    super.key,
    required this.onFilterSelected,
    required this.filters,
  });

  @override
  State<FilterSelectorWidget> createState() => _FilterSelectorWidgetState();
}

class _FilterSelectorWidgetState extends State<FilterSelectorWidget> {
  late CameraFilter selectedFilter;

  @override
  void initState() {
    super.initState();
    selectedFilter = widget.filters.first;
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 80.h,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        itemCount: widget.filters.length,
        itemBuilder: (context, index) {
          final filter = widget.filters[index];
          final isSelected = selectedFilter.id == filter.id;

          return GestureDetector(
            onTap: () {
              setState(() => selectedFilter = filter);
              widget.onFilterSelected(filter);
            },
            child: Container(
              margin: EdgeInsets.only(right: 12.w),
              child: Column(
                children: [
                  Container(
                    width: 60.w,
                    height: 60.w,
                    decoration: BoxDecoration(
                      color: isSelected
                          ? Colors.amber
                          : AppColors.myLowOpacityWhite,
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(
                        color: isSelected
                            ? Colors.amber
                            : Colors.transparent,
                        width: 2,
                      ),
                    ),
                    child: Center(
                      child: Text(
                        filter.icon,
                        style: TextStyle(fontSize: 28.sp),
                      ),
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    filter.name,
                    style: TextStyle(
                      fontSize: 10.sp,
                      color: isSelected
                          ? Colors.amber
                          : Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
