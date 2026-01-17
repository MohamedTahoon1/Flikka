import 'package:flikka_app/core/helpers/spacing.dart';
import 'package:flikka_app/core/theme/app_color.dart';
import 'package:flikka_app/core/theme/text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PageViewItem extends StatefulWidget {
  const PageViewItem({
    super.key,
    required this.img,
    required this.title,
    required this.subTitle,
    this.onPressed,
  });

  final String img;
  final String title;
  final String subTitle;
  final VoidCallback? onPressed;

  @override
  State<PageViewItem> createState() => _PageViewItemState();
}

class _PageViewItemState extends State<PageViewItem> {
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final bool isTablet = constraints.maxWidth >= 600;

        return Container(
          width: double.infinity,
          color: AppColor.deepBlue,
          child: Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: isTablet ? 600 : double.infinity,
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: isTablet ? 24.w : 16.w,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    /// IMAGE
                    SizedBox(
                      height: isTablet
                          ? 300.h
                          : MediaQuery.of(context).size.width * 0.6,
                      child: Image.asset(widget.img, fit: BoxFit.contain),
                    ),

                    verticalSpacing(isTablet ? 40 : 24),

                    /// TITLE
                    Text(
                      widget.title,
                      style: Myfonts.font22Weight.copyWith(
                        fontSize: isTablet ? 26.sp : 22.sp,
                      ),
                      textAlign: TextAlign.center,
                    ),

                    verticalSpacing(12),

                    /// SUBTITLE
                    Text(
                      widget.subTitle,
                      style: Myfonts.font16Weight.copyWith(
                        fontSize: isTablet ? 18.sp : 16.sp,
                      ),
                      textAlign: TextAlign.center,
                    ),

                    verticalSpacing(isTablet ? 50 : 36),

                    /// BUTTON
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: widget.onPressed,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColor.buttonColor,
                          padding: EdgeInsets.symmetric(vertical: 18.h),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                        child: Text(
                          "Choose a language",
                          style: Myfonts.font18Weight.copyWith(fontSize: 18.sp),
                        ),
                      ),
                    ),

                    verticalSpacing(isTablet ? 32 : 24),

                    /// LOGIN ROW
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Already a fillolearn user?",
                          style: Myfonts.font16Weight,
                        ),
                        horizntalSpacing(5),
                        Text(
                          "Log in",
                          style: Myfonts.font16Weight.copyWith(
                            color: AppColor.buttonColor,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
