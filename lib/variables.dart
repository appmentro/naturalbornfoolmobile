import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

mystyle(double size, [Color? color, FontWeight fw = FontWeight.w600]) {
  return GoogleFonts.roboto(fontSize: size, color: color, fontWeight: fw);
}

var usercollection = FirebaseFirestore.instance.collection('users');
var videoscollection = FirebaseFirestore.instance.collection('videos');
var hashtagcollection = FirebaseFirestore.instance.collection('hashtag');
var programmaticVideos =
    FirebaseFirestore.instance.collection('programmaticVideos');
var notificationCollection =
    FirebaseFirestore.instance.collection('notification');
var reportingcollection = FirebaseFirestore.instance.collection('reportings');
Reference videosfolder = FirebaseStorage.instance.ref().child('videos');
Reference profileVideosfolder =
    FirebaseStorage.instance.ref().child('profieVideo');
Reference imagesfolder = FirebaseStorage.instance.ref().child('images');
Reference profileImagesfolder =
    FirebaseStorage.instance.ref().child('profileImages');
