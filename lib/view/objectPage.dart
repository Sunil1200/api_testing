
import 'dart:developer';

import 'package:api_testing/Model/apiModel.dart';
import 'package:api_testing/apiServices/fetchObject.dart';
import 'package:flutter/material.dart';

class ObjectsPage extends StatefulWidget {
  @override
  _ObjectsPageState createState() => _ObjectsPageState();
}

class _ObjectsPageState extends State<ObjectsPage> {
  late Future<List<MyObject>> _futureObjects;

  @override
  void initState() {
    super.initState();
    _futureObjects = fetchObjects();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Objects from API")),
      body: FutureBuilder<List<MyObject>>(
        future: _futureObjects,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            log(snapshot.error.toString());
            return Center(child: Text("Error: ${snapshot.error}"));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(child: Text("No Objects Found"));
          } else {
            final objects = snapshot.data!;
            return ListView.builder(
              itemCount: objects.length,
              itemBuilder: (context, index) {
                final obj = objects[index];
                return ListTile(
                  title: Text(obj.name),
                  subtitle: Text("ID: ${obj.id}"),
                  // optionally show data
                  trailing: obj.data.isNotEmpty
                      ? Text(obj.data.toString())
                      : Text("No Data"),
                );
              },
            );
          }
        },
      ),
    );
  }
}