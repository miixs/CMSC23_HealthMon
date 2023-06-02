import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class ScreenArguments {
  Stream<QuerySnapshot> stream;
  ScreenArguments(this.stream);
}
