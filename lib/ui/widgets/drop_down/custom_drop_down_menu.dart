import 'package:flutter/material.dart';

class CustomDropDownMenu extends StatefulWidget {
  final Widget child;
  final BorderRadiusGeometry borderRadius;
  final bool isOpen;
  final bool? initiolOpen;

  const CustomDropDownMenu({
    super.key,
    required this.child,
    this.borderRadius = BorderRadius.zero,
    required this.isOpen,
    this.initiolOpen,
  });

  @override
  State<CustomDropDownMenu> createState() => _CustomDropDownMenuState();
}

class _CustomDropDownMenuState extends State<CustomDropDownMenu> {
  late bool _visible;

  @override
  void initState() {
    super.initState();
    _visible = widget.initiolOpen ?? widget.isOpen;

    // Отложенное переключение на окончательное состояние
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        setState(() {
          _visible = widget.isOpen;
        });
      }
    });
  }

  @override
  void didUpdateWidget(covariant CustomDropDownMenu oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isOpen != widget.isOpen) {
      setState(() {
        _visible = widget.isOpen;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedSize(
      duration: const Duration(milliseconds: 150),
      curve: Curves.easeInOut,
      alignment: Alignment.topCenter,
      child: _visible ? Container(child: widget.child) : SizedBox(width: double.infinity),
    );
  }
}
