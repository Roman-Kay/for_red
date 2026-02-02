import 'package:bf_azim/models/models.dart';

class FundraisingListsItem {
  final List<FundraisingItem> listOfActiveFundraisingItems;
  final List<FundraisingItem> listOfClosedFundraisingItems;

  FundraisingListsItem({required this.listOfActiveFundraisingItems, required this.listOfClosedFundraisingItems});

  FundraisingListsItem copyWith({
    List<FundraisingItem>? listOfActiveFundraisingItems,
    List<FundraisingItem>? listOfClosedFundraisingItems,
  }) {
    return FundraisingListsItem(
      listOfActiveFundraisingItems: listOfActiveFundraisingItems ?? this.listOfActiveFundraisingItems,
      listOfClosedFundraisingItems: listOfClosedFundraisingItems ?? this.listOfClosedFundraisingItems,
    );
  }
}
