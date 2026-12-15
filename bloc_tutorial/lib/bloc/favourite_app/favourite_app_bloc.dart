import 'package:bloc_tutorial/bloc/favourite_app/favourite_app_event.dart';
import 'package:bloc_tutorial/bloc/favourite_app/favourite_app_state.dart';
import 'package:bloc_tutorial/bloc/model/favourite_item_model.dart';
import 'package:bloc_tutorial/repository/favoruite_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FavouriteAppBloc extends Bloc<FavouriteAppEvent, FavouriteAppState> {
  final FavouriteRepository favouriteRepository;
  List<FavouriteItemModel> favouriteList = [];
  List<FavouriteItemModel> tempFavouriteList = [];

  FavouriteAppBloc(this.favouriteRepository) : super(FavouriteAppState()) {
    on<FetchFavouriteList>(_fetchFavouriteList);
    on<FavouriteItems>(_addFavouriteItem);
    on<SelectItem>(selectedItem);
    on<UnSelectItem>(unSelectIedtem);
    on<DeleteItem>(_deleteItem);
  }

  // Fetch Favourite List
  Future<void> _fetchFavouriteList(
    FetchFavouriteList event,
    Emitter<FavouriteAppState> emit,
  ) async {
    final favouriteItems = await favouriteRepository.fetchItems();

    emit(
      state.copyWith(
        favouriteList: favouriteItems,
        tempFavouriteList: List.of(favouriteItems),
        listStatus: ListStatus.success,
      ),
    );
  }

  // Update Favourite Item
  Future<void> _addFavouriteItem(
    FavouriteItems event,
    Emitter<FavouriteAppState> emit,
  ) async {
    final favouriteList = List<FavouriteItemModel>.of(state.favouriteList);

    final index = favouriteList.indexWhere(
      (element) => element.id == event.item.id,
    );

    if (index == -1) return;

    favouriteList[index] = event.item;

    final tempFavouriteList = state.tempFavouriteList
        .map((item) => item.id == event.item.id ? event.item : item)
        .toList();

    emit(
      state.copyWith(
        favouriteList: favouriteList,
        tempFavouriteList: tempFavouriteList,
      ),
    );
  }

  // Select Item
  void selectedItem(SelectItem events, Emitter<FavouriteAppState> emit) {
    final tempFavouriteItemList = List<FavouriteItemModel>.of(
      state.tempFavouriteItemList,
    );

    if (tempFavouriteItemList.any((item) => item.id == events.item.id)) return;

    tempFavouriteItemList.add(events.item);
    emit(state.copyWith(tempFavouriteItemList: tempFavouriteItemList));
  }

  void _deleteItem(DeleteItem events, Emitter<FavouriteAppState> emit) async {
    for (int i = 0; i < tempFavouriteList.length; i++) {
      favouriteList.remove(tempFavouriteList[i]);
    }

    tempFavouriteList.clear();
    emit(
      state.copyWith(
        favouriteList: List.from(favouriteList),
        tempFavouriteList: List.from(tempFavouriteList),
      ),
    );
  }

  // UnSelect Item
  void unSelectIedtem(
    UnSelectItem events,
    Emitter<FavouriteAppState> emit,
  ) async {
    final tempFavouriteItemList = List<FavouriteItemModel>.of(
      state.tempFavouriteItemList,
    );

    tempFavouriteItemList.removeWhere((item) => item.id == events.item.id);

    emit(state.copyWith(tempFavouriteItemList: tempFavouriteItemList));
  }
}
