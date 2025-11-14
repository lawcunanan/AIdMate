import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'lat_lng.dart';
import 'place.dart';
import 'uploaded_file.dart';
import '/backend/backend.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '/auth/firebase_auth/auth_util.dart';

bool? checkRole(String? role) {
  return role == 'model' ? true : false;
}

List<dynamic>? restartChat(
  int? index,
  List<dynamic>? chatHistory,
) {
  // Validate inputs
  if (index == null ||
      chatHistory == null ||
      index < 0 ||
      index >= chatHistory.length) {
    return chatHistory; // Return the original list if inputs are invalid
  }

  // Return a new list containing only items up to the specified index
  return chatHistory.sublist(0, index);
}

Color? convertColor(String? color) {
  // Check if the color string is not null or empty
  if (color != null && color.isNotEmpty) {
    // Remove the '#' symbol if it exists
    String cleanColor = color.replaceAll('#', '');

    // Check if the cleaned color string has 6 or 8 characters (for regular or RGBA hex)
    if (cleanColor.length == 6 || cleanColor.length == 8) {
      return Color(int.parse('0xFF$cleanColor'));
    }
  }
  // Return null if the color string is invalid or null
  return null;
}

double? mapDistance(
  LatLng? currentLoc,
  double? hospitalLat,
  double? hospitalLng,
) {
  // Ensure the input values are not null
  if (currentLoc == null || hospitalLat == null || hospitalLng == null) {
    return null;
  }

  const R = 6371; // Radius of Earth in kilometers

  // Extract the latitudes and longitudes
  double currentLat = currentLoc.latitude;
  double currentLng = currentLoc.longitude;

  // Convert degrees to radians
  final phi1 = currentLat * math.pi / 180;
  final phi2 = hospitalLat * math.pi / 180;
  final deltaPhi = (hospitalLat - currentLat) * math.pi / 180;
  final deltaLambda = (hospitalLng - currentLng) * math.pi / 180;

  // Haversine formula
  final a = math.sin(deltaPhi / 2) * math.sin(deltaPhi / 2) +
      math.cos(phi1) *
          math.cos(phi2) *
          math.sin(deltaLambda / 2) *
          math.sin(deltaLambda / 2);
  final c = 2 * math.atan2(math.sqrt(a), math.sqrt(1 - a));

  // Calculate and round off the distance in kilometers
  double distance = R * c;
  return distance;
}

bool? mapRate(int? rate) {
  if (rate != null && rate > 1) {
    return true;
  } else {
    return false;
  }
}

LatLng? mapReturnLatLng(
  double? lat,
  double? lng,
) {
  // return latlng combine
  if (lat != null && lng != null) {
    return LatLng(lat, lng);
  } else {
    return null;
  }
}

bool? conditionBoolean(String? value) {
  if (value == 'true') {
    return true;
  } else {
    return false;
  }
}

String? openingHours(List<dynamic>? openingHoursJson) {
  // Ensure the input list is not null
  if (openingHoursJson == null || openingHoursJson.isEmpty) {
    return 'NA';
  }

  // Get the current day based on the Philippines timezone (Asia/Manila)
  final now =
      DateTime.now().toUtc().add(Duration(hours: 8)); // Adjust to PH time
  final currentDay = DateFormat('EEEE').format(now); // Get full weekday name

  // Search for the current day's entry
  for (final entry in openingHoursJson) {
    if (entry.startsWith(currentDay)) {
      // Extract the opening hours
      final parts = entry.split(': ');
      if (parts.length == 2) {
        return parts[1]; // Return the hours part (e.g., "Open 24 hours")
      }
    }
  }

  return 'No matching day found';
}

List<String> pictureLinkList(
  List<String>? pictureRef,
  String apiKey,
  int? width,
) {
  // Default image URL if `pictureRef` is null
  const defaultImageUrl =
      "https://static.vecteezy.com/system/resources/previews/000/580/411/original/hospital-logo-and-symbols-template-icons-vector.jpg";

  // Check if pictureRef is null or empty
  if (pictureRef == null || pictureRef.isEmpty) {
    return [defaultImageUrl];
  }

  // Process the list of picture references
  return pictureRef.map((ref) {
    // Build the full URL using the provided API key and width if specified
    return 'https://maps.googleapis.com/maps/api/place/photo?maxwidth=$width&photo_reference=$ref&key=$apiKey';
  }).toList();
}

String pictureLink(
  String pictureRef,
  String apiKey,
  int? width,
) {
  // return image path
  // Check if the input values are not null or empty
  if (pictureRef != 'null') {
    // Construct the image path using the provided parameters
    return 'https://maps.googleapis.com/maps/api/place/photo?maxwidth=$width&photo_reference=$pictureRef&key=$apiKey';
  }

  // Return null if any of the input values are invalid
  return 'https://static.vecteezy.com/system/resources/previews/000/580/411/original/hospital-logo-and-symbols-template-icons-vector.jpg';
}

bool? conditionChat(
  String? value,
  String? compare,
) {
  // Check if the input values are not null
  if (value != null && compare != null) {
    // Check if the value is equal to the compare value
    if (value == compare) {
      return true;
    } else {
      // Check if the value is almost the same as the compare value
      if (value.contains(compare) || compare.contains(value)) {
        return true;
      }
    }
  }
  // Return false if the conditions are not met
  return false;
}

List<double>? mapDoubleLatLng(LatLng? latlng) {
  // return double of lat and lng
  // Check if the input LatLng object is not null
  if (latlng != null) {
    // Return a list containing the latitude and longitude doubled
    return [latlng.latitude.toDouble(), latlng.longitude.toDouble()];
  }

  // Return null if the input LatLng object is null
  return null;
}

List<dynamic>? hospitalListchat(
  String? select,
  List<dynamic>? mapHistory,
) {
  if (select == null || mapHistory == null || mapHistory.isEmpty) return null;

  for (var element in mapHistory) {
    if (element.containsKey(select)) {
      return element[select];
    }
  }

  return ["null"];
}

String? hospitalSinglechat(
  String? select,
  List<dynamic>? mapHistory,
) {
  if (select == null || mapHistory == null || mapHistory.isEmpty) return "NA";

  for (var element in mapHistory) {
    if (element.containsKey(select)) {
      return element[select];
    }
  }

  return "NA";
}

double? rateDouble(String? rate) {
  // convert the rate param into double but check if rate has decimal and if not have decimal  then return  with decimal like adding .0 to make a decimal
  if (rate == null) {
    return null;
  }

  if (!rate.contains('.')) {
    return double.parse('$rate.0');
  }

  return double.parse(rate);
}

String? latlngString(LatLng? latlng) {
  // convert latlng to string
  if (latlng == null) {
    return null;
  }
  return '${latlng.latitude},${latlng.longitude}';
}

String? converBirthday(DateTime? birthday) {
  //   // convert birthday to age lke 18 yearold
  if (birthday == null) {
    return null;
  }

  final age = DateTime.now().year - birthday.year;
  return '$age years old';
}

String? divideAddress(
  String? code,
  String? type,
) {
  if (code == null || type == null) return 'Invalid data';

  List<String> parts = code.split('|');
  if (parts.length != 2) return 'Invalid format';

  if (type == 'code') {
    return parts[0]; // Return only the code
  } else if (type == 'name') {
    return parts[1]; // Return only the name
  }

  return '';
}

List<dynamic>? dropdownAddress(
  List<dynamic>? results,
  String? type,
) {
  if (results == null || type == null) return null;

  // Sort the list alphabetically by name
  results.sort((a, b) => (a['name'] as String).compareTo(b['name'] as String));

  return results.map((item) {
    if (type == 'code') {
      return '${item['code']}|${item['name']}';
    } else if (type == 'name') {
      return item['name'] as String;
    }
    return '';
  }).toList();
}

String? distanceType(double? distanceValue) {
  if (distanceValue == null) {
    return null; // Return null if the distance is not provided
  }

  if (distanceValue >= 1) {
    return '${distanceValue.toStringAsFixed(2)}km'; // Display in kilometers
  } else {
    return '${(distanceValue * 1000).toStringAsFixed(0)}m'; // Convert to meters
  } // Return "km" if >= 1, otherwise "m"
}

List<String>? collValue(String? collectionValue) {
  if (collectionValue == null || collectionValue.isEmpty) {
    return null;
  }

  // Define regex patterns to find and extract relevant content
  final RegExp healthRegex = RegExp(
      r'\[Collection Health\]:\s*([^|]+)\|([^|]+)\|(.+)',
      caseSensitive: false);
  final RegExp contactRegex =
      RegExp(r'\[Collection Contact\]:\s*([^|]+)\|(.+)', caseSensitive: false);

  // Search for a match in the text
  final healthMatch = healthRegex.firstMatch(collectionValue);
  if (healthMatch != null) {
    return [
      healthMatch.group(1)!.trim(),
      healthMatch.group(2)!.trim(),
      healthMatch.group(3)!.trim()
    ];
  }

  final contactMatch = contactRegex.firstMatch(collectionValue);
  if (contactMatch != null) {
    return [contactMatch.group(1)!.trim(), contactMatch.group(2)!.trim()];
  }

  return null; // Return null if no valid data is found
}

String? originDestination(String? destination) {
  if (destination == null || destination.isEmpty) return null;

  return 'https://www.google.com/maps/dir/?api=1&origin=Current+Location&destination=$destination';
}
