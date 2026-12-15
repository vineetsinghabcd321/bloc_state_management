import 'package:bloc_tutorial/bloc/model/favourite_item_model.dart';
import 'package:equatable/equatable.dart';

enum ListStatus { loading, success, failure }

class FavouriteAppState extends Equatable {
  final List<FavouriteItemModel> favouriteList;
  final List<FavouriteItemModel> tempFavouriteList;
  final ListStatus listStatus;
  final List<FavouriteItemModel> tempFavouriteItemList;

  const FavouriteAppState({
    this.favouriteList = const [],
    this.listStatus = ListStatus.loading,
    this.tempFavouriteList = const [],
    this.tempFavouriteItemList = const [],
  });

  FavouriteAppState copyWith({
    List<FavouriteItemModel>? favouriteList,
    ListStatus? listStatus,
    List<FavouriteItemModel>? tempFavouriteList,
    List<FavouriteItemModel>? tempFavouriteItemList,
  }) {
    return FavouriteAppState(
      favouriteList: favouriteList ?? this.favouriteList,
      listStatus: listStatus ?? this.listStatus,
      tempFavouriteList: tempFavouriteList ?? this.tempFavouriteList,
      tempFavouriteItemList:
          tempFavouriteItemList ?? this.tempFavouriteItemList,
    );
  }

  @override
  List<Object?> get props => [
    favouriteList,
    listStatus,
    tempFavouriteList,
    tempFavouriteItemList,
  ];
}
