import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'custom_text.dart';

class CustomInformation extends StatelessWidget {
  const CustomInformation({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    required this.icon,
  });

  final String name;
  final String post;
  final String description;
  final Widget icon;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: ScreenUtil().setWidth(20),
        vertical: ScreenUtil().setHeight(8),
      ),
      child: Row(
        children: [
          icon,
          SizedBox(width: ScreenUtil().setWidth(12)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: name,
                  fontSize: ScreenUtil().setSp(15),
                  color: Colors.grey,
                  fontWeight: FontWeight.bold,
                ),
                CustomText(
                  text: post,
                  fontSize: ScreenUtil().setSp(16),
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
                CustomText(
                  text: description,
                  fontSize: ScreenUtil().setSp(13),
                  color: Colors.grey,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
