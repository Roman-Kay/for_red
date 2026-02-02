import 'package:bf_azim/models/models.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HelpChooseTextList extends Cubit<List<String>> {
  FeedbackCategory? selectedCategory;

  HelpChooseTextList() : super(['', '', '', '', '']);

  void changeChooseText({required final int index, required final String text}) {
    List<String> helpList = List.from(state);
    // первый элемент это список категорий
    if (index == 0) {
      if (state.first == text) {
        helpList.removeAt(0);
        helpList.insert(0, '');
        selectedCategory = null;
        return emit(helpList);
      } else {
        helpList.removeAt(0);
        helpList.insert(0, text);
        return emit(helpList);
      }
    } else {
      helpList.removeAt(index);
      helpList.insert(index, text);
      return emit(helpList);
    }
  }

  void changeChooseCategory({required FeedbackCategory category}) {
    List<String> helpList = List.from(state);
    if (state.first == category.title) {
      // Если выбрана та же категория, снимаем выбор
      helpList.removeAt(0);
      helpList.insert(0, '');
      selectedCategory = null;
    } else {
      // Сохраняем title для отображения и объект категории
      helpList.removeAt(0);
      helpList.insert(0, category.title);
      selectedCategory = category;
    }
    emit(helpList);
  }

  void reset() {
    selectedCategory = null;
    emit(['', '', '', '', '']);
  }
}
