import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<PersonModel> personList = [
    PersonModel(name: null),
    PersonModel(name: "Amit"),
    PersonModel(name: "Rahul"),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Home Screen")),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemBuilder: (BuildContext context, int index) {
                return ListTile(title: Text(personList[index].name!));
              },
              itemCount: personList.length,
            ),
          ),
          FloatingActionButton(
            onPressed: () {
              Map<String, dynamic> data = {'vineet': 21, "vikas": 32};

              //   PersonModel model = PersonModel.fromJson(data);
            },
          ),
        ],
      ),
    );
  }
}

class PersonModel {
  final String? name;
  PersonModel({required this.name});
}
