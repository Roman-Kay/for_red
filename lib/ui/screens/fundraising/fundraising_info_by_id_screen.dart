import 'package:auto_route/auto_route.dart';
import 'package:bf_azim/api/api.dart';
import 'package:bf_azim/models/models.dart';
import 'package:bf_azim/ui/screens/fundraising/fundraising_info_screen.dart';
import 'package:bf_azim/ui/widgets/adaptive_loading_indicator.dart';
import 'package:bf_azim/ui/widgets/bars/top_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

@RoutePage()
class FundraisingInfoByIdScreen extends StatefulWidget {
  @PathParam('id')
  final int id;

  const FundraisingInfoByIdScreen({super.key, @PathParam('id') required this.id});

  @override
  State<FundraisingInfoByIdScreen> createState() => _FundraisingInfoByIdScreenState();
}

class _FundraisingInfoByIdScreenState extends State<FundraisingInfoByIdScreen> {
  final ApiService _apiService = ApiService.create();
  FundraisingItem? _fundraisingItem;
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadFundraisingItem();
  }

  Future<void> _loadFundraisingItem() async {
    try {
      final response = await _apiService.fetchFundraisingItemById(widget.id);
      setState(() {
        _fundraisingItem = response.data;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Scaffold(
        body: SafeArea(
          child: Column(
            children: [
              SizedBox(height: 16.h),
              TopBar(label: 'Сбор'),
              const Expanded(child: Center(child: AdaptiveLoadingIndicator())),
            ],
          ),
        ),
      );
    }

    if (_error != null || _fundraisingItem == null) {
      return Scaffold(
        body: SafeArea(
          child: Column(
            children: [
              SizedBox(height: 16.h),
              TopBar(label: 'Сбор'),
              Expanded(
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(_error ?? 'Не удалось загрузить сбор', style: const TextStyle(color: Colors.red)),
                      SizedBox(height: 16.h),
                      ElevatedButton(
                        onPressed: () {
                          setState(() {
                            _isLoading = true;
                            _error = null;
                          });
                          _loadFundraisingItem();
                        },
                        child: const Text('Повторить'),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }

    // Определяем active на основе поля active в данных
    final active = _fundraisingItem!.active == 1;

    return FundraisingInfoScreen(fundraisingItem: _fundraisingItem!, active: active);
  }
}
