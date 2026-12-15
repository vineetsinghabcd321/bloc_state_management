import 'package:bloc_tutorial/bloc/model/favourite_item_model.dart';
import 'package:equatable/equatable.dart';

abstract class FavouriteAppEvent extends Equatable {
  @override
  List<Object> get props => [];
}

class FetchFavouriteList extends FavouriteAppEvent {}

class SelectItem extends FavouriteAppEvent {
  final FavouriteItemModel item;
  SelectItem({required this.item});
}

class UnSelectItem extends FavouriteAppEvent {
  final FavouriteItemModel item;
  UnSelectItem({required this.item});
}

class FavouriteItems extends FavouriteAppEvent {
  final FavouriteItemModel item;

  FavouriteItems({required this.item});

  @override
  List<Object> get props => [item];
}

class DeleteItem extends FavouriteAppEvent {}
