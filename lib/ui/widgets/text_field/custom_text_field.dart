import 'package:bf_azim/utils/colors.dart';
import 'package:bf_azim/utils/ruble_formatter.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomTextField extends StatefulWidget {
  final FocusNode focusNode;

  final TextEditingController? controller;
  final void Function(String)? onChanged;
  final Function()? onTap;
  final TextInputType? keyboardType;
  final bool? removeHeight;
  final double? height;
  final Widget? prefixIcon;
  final Widget? sufixIcon;
  final Function()? onTapOutside;
  final Function()? onEditingComplete;
  final bool? removeBorder;
  final bool? verticalPadding;
  final Color? backgroundColor;
  final String? hintText;
  final Color? hintColor;
  final bool? enabled;
  final bool? smallPadingPrefixIcon;
  final bool? multiLines;
  final bool bigContentPadding;
  final bool? notCheckFocusForBorder;
  final List<TextInputFormatter>? inputFormatters;
  final bool showRubleSymbol;

  const CustomTextField({
    super.key,
    required this.focusNode,
    required this.controller,
    this.onTap,

    this.onChanged,
    this.keyboardType,
    this.prefixIcon,
    this.sufixIcon,
    this.onTapOutside,
    this.onEditingComplete,
    this.removeHeight,
    this.height,
    this.verticalPadding,
    this.removeBorder,
    this.backgroundColor,
    this.hintText,
    this.hintColor,
    this.enabled,
    this.smallPadingPrefixIcon,
    this.multiLines,
    this.bigContentPadding = false,
    this.notCheckFocusForBorder,
    this.inputFormatters,
    this.showRubleSymbol = false,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  @override
  Widget build(BuildContext context) {
    return TapRegion(
      onTapOutside: (event) {
        FocusScope.of(context).unfocus();
      },
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(12.r), color: widget.backgroundColor ?? AppColors.whiteColor),
        child: Padding(
          padding: (widget.prefixIcon != null) ? EdgeInsets.symmetric(horizontal: 12.w) : EdgeInsets.symmetric(horizontal: 16.w),
          child: ValueListenableBuilder(
            valueListenable: widget.controller!,
            builder: (context, value, child) {
              return Row(
                children: [
                  if (widget.prefixIcon != null) widget.prefixIcon!,
                  if (widget.prefixIcon != null) SizedBox(width: widget.smallPadingPrefixIcon == true ? 2.w : 8.w),

                  Expanded(
                    child: TextFormField(
                      onTapOutside: (event) {
                        FocusScope.of(context).unfocus();
                      },
                      onTap: widget.onTap,
                      cursorColor: AppColors.blackColor,
                      textAlignVertical: TextAlignVertical.center,
                      cursorHeight: 16.sp,
                      onChanged: widget.onChanged,
                      onEditingComplete: () {
                        if (widget.onEditingComplete != null) {
                          widget.onEditingComplete!();
                        } else {
                          WidgetsBinding.instance.addPostFrameCallback((_) {
                            FocusScope.of(context).requestFocus(FocusNode());
                          });
                        }
                      },

                      enabled: widget.enabled,
                      keyboardType: widget.keyboardType,
                      focusNode: widget.focusNode,
                      controller: widget.controller,
                      inputFormatters: [
                        if (widget.showRubleSymbol) RubleFormatter(),
                        if (widget.inputFormatters != null) ...widget.inputFormatters!,
                      ],
                      minLines: widget.multiLines == true ? 4 : 1,
                      maxLines: widget.multiLines == true ? 100 : 1,
                      style: TextStyle(color: AppColors.blackColor, fontSize: 16.h, fontWeight: FontWeight.w500, height: 1),
                      decoration: InputDecoration(
                        contentPadding: EdgeInsets.symmetric(vertical: widget.bigContentPadding == true ? 20.h : 16.h, horizontal: 0),
                        hintText: widget.hintText,
                        hintStyle: TextStyle(
                          color: widget.hintColor ?? AppColors.greyA4Color,
                          fontSize: 16.h,
                          fontWeight: FontWeight.w500,
                          height: 1,
                        ),
                        isDense: true,
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                  if (widget.sufixIcon != null && widget.controller != null && widget.controller!.text.isNotEmpty) ...[
                    SizedBox(width: 8.w),
                    widget.sufixIcon!,
                  ],
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
