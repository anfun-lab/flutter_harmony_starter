import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EmptyState extends StatelessWidget {
  const EmptyState({
    super.key,
    this.message = '暂无数据',
    this.icon,
    this.description,
    this.actionButton,
  });

  final String message;
  final Widget? icon;
  final String? description;
  final Widget? actionButton;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      alignment: Alignment.center,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          if (icon != null) ...[
            icon!,
            SizedBox(height: 16.h),
          ],
          Text(
            message,
            style: TextStyle(
              fontSize: 18.sp,
              color: Colors.grey[600],
              fontWeight: FontWeight.w500,
            ),
          ),
          if (description != null) ...[
            SizedBox(height: 8.h),
            Text(
              description!,
              style: TextStyle(
                fontSize: 14.sp,
                color: Colors.grey[500],
              ),
              textAlign: TextAlign.center,
            ),
          ],
          if (actionButton != null) ...[
            SizedBox(height: 24.h),
            actionButton!,
          ],
        ],
      ),
    );
  }
}
