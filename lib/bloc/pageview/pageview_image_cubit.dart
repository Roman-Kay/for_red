import 'package:flutter_bloc/flutter_bloc.dart';

class PageviewImageCubit extends Cubit<int> {
  PageviewImageCubit() : super(0);

  void changePage(int pageIndex) {
    if (pageIndex < 0) {
      throw StateError('Page index cannot be negative');
    }
    emit(pageIndex);
  }
}
