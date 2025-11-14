// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

Future<String?> getUserInfo(
  DocumentReference? userRef,
  String? collectionName,
) async {
  if (userRef == null || collectionName == null || collectionName.isEmpty) {
    return null;
  }

  try {
    DocumentSnapshot? userSnapshot;
    QuerySnapshot? querySnapshot;

    if (collectionName == 'User') {
      // Fetch only one user document directly using userRef
      userSnapshot = await userRef.get();

      if (userSnapshot.exists) {
        Map<String, dynamic> userData =
            userSnapshot.data() as Map<String, dynamic>;
        return userData.entries
            .map((entry) => '${entry.key}: {${entry.value}}')
            .join(', ');
      }

      return null; // Return null if user document doesn't exist
    } else {
      String fieldRef = collectionName == 'health'
          ? 'he_UserREF'
          : collectionName == 'emergencyno'
              ? 'em_UserREF'
              : '';

      if (fieldRef.isEmpty) return null; // Invalid collection

      // Query Firestore for matching documents
      querySnapshot = await FirebaseFirestore.instance
          .collection(collectionName)
          .where(fieldRef, isEqualTo: userRef)
          .get();
    }

    // Handle multiple documents for other collections
    List<String> formattedDataList = [];
    if (querySnapshot != null && querySnapshot.docs.isNotEmpty) {
      for (var doc in querySnapshot.docs) {
        Map<String, dynamic> userData = doc.data() as Map<String, dynamic>;
        formattedDataList.add(userData.entries
            .map((entry) => '${entry.key}: {${entry.value}}')
            .join(', '));
      }
    }

    // If no data found, return null
    if (formattedDataList.isEmpty) return null;

    // Return all records as a single string, separated by new lines
    return formattedDataList.join('\n');
  } catch (e) {
    debugPrint('Error fetching user info: $e');
    return null;
  }
}
