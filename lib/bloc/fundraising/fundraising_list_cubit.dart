import 'package:bf_azim/models/models.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FundraisingListCubit extends Cubit<FundraisingListsItem> {
  FundraisingListCubit() : super(FundraisingListsItem(listOfActiveFundraisingItems: [], listOfClosedFundraisingItems: []));

  void changeLoveOfFundraisingItem(FundraisingItem fundraisingItem) {
    final List<FundraisingItem> helpListOfActiveFundraisingItems = state.listOfActiveFundraisingItems;
    final List<FundraisingItem> helpListOfClosedFundraisingItems = state.listOfClosedFundraisingItems;
    // смотрим если такой в сбор в активных
    int indexInActiveList = helpListOfActiveFundraisingItems.indexOf(fundraisingItem);
    // если есть
    if (indexInActiveList != -1) {
      // тогда меняем love в активных сборках у конкретного элемента
      helpListOfActiveFundraisingItems[indexInActiveList] = fundraisingItem.copyWith(love: !fundraisingItem.love);
      // если нет в актиных то 100 процентов будет в закртых и меняем там
    } else {
      int indexInClosedList = helpListOfClosedFundraisingItems.indexOf(fundraisingItem);
      helpListOfClosedFundraisingItems[indexInClosedList] = fundraisingItem.copyWith(love: !fundraisingItem.love);
    }
    emit(
      FundraisingListsItem(
        listOfActiveFundraisingItems: helpListOfActiveFundraisingItems,
        listOfClosedFundraisingItems: helpListOfClosedFundraisingItems,
      ),
    );
  }
}
