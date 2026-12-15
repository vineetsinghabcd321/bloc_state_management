import 'package:bloc_tutorial/bloc/favourite_app/favourite_app_bloc.dart';
import 'package:bloc_tutorial/bloc/favourite_app/favourite_app_event.dart';
import 'package:bloc_tutorial/bloc/favourite_app/favourite_app_state.dart';
import 'package:bloc_tutorial/bloc/model/favourite_item_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FavouriteAppScreen extends StatefulWidget {
  const FavouriteAppScreen({super.key});

  @override
  State<FavouriteAppScreen> createState() => _FavouriteAppScreenState();
}

class _FavouriteAppScreenState extends State<FavouriteAppScreen> {
  @override
  void initState() {
    super.initState();
    context.read<FavouriteAppBloc>().add(FetchFavouriteList());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Favourite App"),
        actions: [
          BlocBuilder<FavouriteAppBloc, FavouriteAppState>(
            builder: (context, state) {
              return Visibility(
                visible: state.tempFavouriteItemList.isNotEmpty,
                child: IconButton(
                  onPressed: () {
                    context.read<FavouriteAppBloc>().add(DeleteItem());
                  },
                  icon: const Icon(Icons.delete, color: Colors.red),
                ),
              );
            },
          ),
        ],
      ),

      body: BlocBuilder<FavouriteAppBloc, FavouriteAppState>(
        builder: (context, state) {
          switch (state.listStatus) {
            case ListStatus.loading:
              return Center(child: CircularProgressIndicator());
            case ListStatus.failure:
              return Text("Somethings went wrong");
            case ListStatus.success:
              return ListView.builder(
                itemBuilder: (BuildContext context, int index) {
                  final item = state.favouriteList[index];
                  return Card(
                    child: ListTile(
                      leading: Checkbox(
                        value: state.tempFavouriteItemList.any(
                          (selectedItem) => selectedItem.id == item.id,
                        ),
                        onChanged: (value) {
                          if (value!) {
                            context.read<FavouriteAppBloc>().add(
                              SelectItem(item: item),
                            );
                          } else {
                            context.read<FavouriteAppBloc>().add(
                              UnSelectItem(item: item),
                            );
                          }
                        },
                      ),
                      title: Text(item.value.toString()),
                      trailing: IconButton(
                        onPressed: () {
                          context.read<FavouriteAppBloc>().add(
                            FavouriteItems(
                              item: FavouriteItemModel(
                                id: item.id,
                                isFavourite: item.isFavourite ? false : true,
                                value: item.value,
                              ),
                            ),
                          );
                        },
                        icon: Icon(
                          item.isFavourite
                              ? Icons.favorite
                              : Icons.favorite_border_outlined,
                        ),
                      ),
                    ),
                  );
                },
                itemCount: state.favouriteList.length,
              );
          }
        },
      ),
    );
  }
}
