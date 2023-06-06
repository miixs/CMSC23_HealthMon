import 'package:flutter/material.dart';
import 'package:health_monitoring_app/models/UserDetail.dart';
import 'package:health_monitoring_app/providers/UserDetailListProvider.dart';
import 'package:provider/provider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AddLog extends StatelessWidget {
  final String data;
  AddLog({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Add Student Log'),
      ),
      body: Column(
        children: [
          Container(
            padding: EdgeInsets.all(30),
            child: Center(
              child: Text(
                'Are you sure you want to add a loga for $data?',
                style: TextStyle(fontSize: 24),
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: Text('Yes'),
          ),
        ],
      ),
    );
  }
}
